package de.umzugtresor.app

import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileInputStream
import java.io.FileNotFoundException
import java.io.IOException

/**
 * „Öffnen mit…"-Brücke (Spezifikation §10.21): Die Activity nimmt
 * ACTION_VIEW-/ACTION_EDIT-Intents für TXT/MD/CSV/DOCX/PDF entgegen
 * (Intent-Filter im Manifest), kopiert die übergebene content://-URI
 * mit Größenlimit in den App-Cache und meldet Intents an die
 * Dart-Seite (ExternalDocumentRouter). Fehler werden ausschließlich
 * als feste Codes gemeldet (too_large, not_found, denied, io) —
 * keine Pfade, keine Stacktraces, keine fremden Paketnamen.
 */
class MainActivity : FlutterActivity() {

    companion object {
        private const val METHOD_CHANNEL = "de.umzugtresor.app/external_docs"
        private const val EVENT_CHANNEL = "de.umzugtresor.app/external_docs_events"

        /** Schutzgrenze beim Kopieren (Spiegel zu DocumentOpenLimits). */
        private const val MAX_COPY_BYTES: Long = 200L * 1024 * 1024
    }

    private var eventSink: EventChannel.EventSink? = null

    /** Kaltstart-Intent, wird von Dart einmalig abgeholt. */
    private var pendingInitialIntent: Map<String, String>? = null

    /** Sitzungs-Schreibrechte je URI (aus den Intent-Flags). */
    private val sessionWriteGrants = mutableSetOf<String>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, METHOD_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "takeInitialIntent" -> {
                        val pending = pendingInitialIntent
                        pendingInitialIntent = null
                        result.success(pending)
                    }
                    "readUri" -> {
                        val uriString = call.argument<String>("uri")
                        if (uriString == null) {
                            result.error("io", null, null)
                        } else {
                            readUri(Uri.parse(uriString), result)
                        }
                    }
                    "writeUri" -> {
                        val uriString = call.argument<String>("uri")
                        val localPath = call.argument<String>("localPath")
                        if (uriString == null || localPath == null) {
                            result.error("io", null, null)
                        } else {
                            writeUri(Uri.parse(uriString), localPath, result)
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, sink: EventChannel.EventSink?) {
                    eventSink = sink
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                }
            })

        handleDocumentIntent(intent, isInitial = true)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleDocumentIntent(intent, isInitial = false)
    }

    /** Nimmt einen Dokument-Intent entgegen: Grant sichern, an Dart melden. */
    private fun handleDocumentIntent(intent: Intent?, isInitial: Boolean) {
        if (intent == null) return
        val action = intent.action ?: return
        if (action != Intent.ACTION_VIEW && action != Intent.ACTION_EDIT) return
        val uri = intent.data ?: return

        // Persistierbares Recht übernehmen, wenn die Quelle es anbietet
        // (SAF-Kontexte) — Voraussetzung für „Im Original speichern".
        if (intent.flags and Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION != 0) {
            val takeFlags = intent.flags and
                (Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
            if (takeFlags != 0) {
                try {
                    contentResolver.takePersistableUriPermission(uri, takeFlags)
                } catch (e: SecurityException) {
                    // Kein persistierbarer Grant — Sitzungsrecht genügt zum Lesen.
                }
            }
        }
        if (intent.flags and Intent.FLAG_GRANT_WRITE_URI_PERMISSION != 0) {
            sessionWriteGrants.add(uri.toString())
        }

        val payload = mapOf("uri" to uri.toString(), "action" to action)
        val sink = eventSink
        if (sink != null && !isInitial) {
            sink.success(payload)
        } else if (pendingInitialIntent == null) {
            pendingInitialIntent = payload
        } else if (sink != null) {
            sink.success(payload)
        } else {
            pendingInitialIntent = payload
        }
    }

    /** Ob für die URI ein Schreibrecht besteht (persistiert oder Sitzung). */
    private fun canWriteBack(uri: Uri): Boolean {
        if (sessionWriteGrants.contains(uri.toString())) return true
        return try {
            contentResolver.persistedUriPermissions.any {
                it.uri == uri && it.isWritePermission
            }
        } catch (e: SecurityException) {
            false
        }
    }

    /** Kopiert die URI in den App-Cache; meldet nur feste Fehler-Codes. */
    private fun readUri(uri: Uri, result: MethodChannel.Result) {
        try {
            var displayName = ""
            var declaredSize = -1L
            var cursor: Cursor? = null
            try {
                cursor = contentResolver.query(uri, null, null, null, null)
                if (cursor != null && cursor.moveToFirst()) {
                    val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (nameIndex >= 0) {
                        displayName = cursor.getString(nameIndex) ?: ""
                    }
                    val sizeIndex = cursor.getColumnIndex(OpenableColumns.SIZE)
                    if (sizeIndex >= 0 && !cursor.isNull(sizeIndex)) {
                        declaredSize = cursor.getLong(sizeIndex)
                    }
                }
            } catch (e: Exception) {
                // Metadaten sind optional — der Kopierlauf entscheidet.
            } finally {
                cursor?.close()
            }
            if (declaredSize > MAX_COPY_BYTES) {
                result.error("too_large", null, null)
                return
            }
            val mimeType = try {
                contentResolver.getType(uri) ?: ""
            } catch (e: Exception) {
                ""
            }

            val dir = File(cacheDir, "external_docs")
            if (!dir.exists()) dir.mkdirs()
            val target = File(dir, "doc_${System.currentTimeMillis()}")
            val input = contentResolver.openInputStream(uri)
                ?: throw FileNotFoundException()
            var total = 0L
            input.use { stream ->
                target.outputStream().use { out ->
                    val buffer = ByteArray(64 * 1024)
                    while (true) {
                        val read = stream.read(buffer)
                        if (read < 0) break
                        total += read
                        if (total > MAX_COPY_BYTES) {
                            target.delete()
                            result.error("too_large", null, null)
                            return
                        }
                        out.write(buffer, 0, read)
                    }
                }
            }
            result.success(
                mapOf(
                    "localPath" to target.absolutePath,
                    "displayName" to displayName,
                    "mimeType" to mimeType,
                    "sizeBytes" to total,
                    "canWriteBack" to canWriteBack(uri),
                ),
            )
        } catch (e: FileNotFoundException) {
            result.error("not_found", null, null)
        } catch (e: SecurityException) {
            result.error("denied", null, null)
        } catch (e: IOException) {
            result.error("io", null, null)
        } catch (e: Exception) {
            result.error("io", null, null)
        }
    }

    /** Schreibt eine lokale Datei in die Quell-URI zurück (truncate). */
    private fun writeUri(uri: Uri, localPath: String, result: MethodChannel.Result) {
        try {
            val source = File(localPath)
            if (!source.exists()) {
                result.error("not_found", null, null)
                return
            }
            val output = contentResolver.openOutputStream(uri, "wt")
            if (output == null) {
                result.error("denied", null, null)
                return
            }
            FileInputStream(source).use { input ->
                output.use { out -> input.copyTo(out) }
            }
            result.success(null)
        } catch (e: FileNotFoundException) {
            result.error("not_found", null, null)
        } catch (e: SecurityException) {
            result.error("denied", null, null)
        } catch (e: IOException) {
            result.error("io", null, null)
        } catch (e: Exception) {
            result.error("io", null, null)
        }
    }
}
