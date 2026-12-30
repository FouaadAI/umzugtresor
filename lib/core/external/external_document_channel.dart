/// Plattform-Brücke für „Öffnen mit…" (Dokument- & Tabellen-Paket,
/// Spezifikation §10.21): Die native Seite (MainActivity) nimmt
/// ACTION_VIEW-/ACTION_EDIT-Intents entgegen, kopiert die übergebene
/// content://-URI mit Größenlimit in den App-Cache und meldet neue
/// Intents an laufende App-Instanzen. Diese Datei definiert den Port
/// (in Tests ersetzbar) und die MethodChannel-Implementierung.
///
/// Fehler-Sanitizing: Die native Seite liefert ausschließlich feste
/// Fehler-Codes (too_large, not_found, denied, io, unsupported) —
/// keine Pfade, keine Stacktraces, keine fremden Paketnamen. Der Port
/// wirft [ExternalDocumentChannelException] mit genau diesem Code;
/// die UI bildet Codes auf kurze lokalisierte Texte ab.
library;

import 'package:flutter/services.dart';

/// Ein eingehender Öffnen-Intent der nativen Seite.
class ExternalDocumentIntent {
  const ExternalDocumentIntent({required this.uri, required this.action});

  /// Die content://-URI des Dokuments.
  final String uri;

  /// `android.intent.action.VIEW` oder `android.intent.action.EDIT`.
  final String action;
}

/// Ergebnis des nativen Kopierens einer URI in den App-Cache.
class ExternalDocumentContent {
  const ExternalDocumentContent({
    required this.localPath,
    required this.displayName,
    required this.mimeType,
    required this.sizeBytes,
    required this.canWriteBack,
  });

  /// Absoluter Pfad der Cache-Kopie (App-eigenes Verzeichnis).
  final String localPath;

  /// Anzeigename aus dem Content-Resolver (kann leer sein).
  final String displayName;

  /// MIME-Typ laut Content-Resolver (kann leer sein).
  final String mimeType;

  /// Größe der Kopie in Bytes.
  final int sizeBytes;

  /// Ob ein persistierter Schreib-Grant auf die Quell-URI besteht.
  final bool canWriteBack;
}

/// Fehler der Brücke mit festem, sanitisiertem Code.
class ExternalDocumentChannelException implements Exception {
  ExternalDocumentChannelException(this.code);

  /// too_large | not_found | denied | io | unsupported
  final String code;

  @override
  String toString() => 'ExternalDocumentChannelException($code)';
}

/// Port der nativen Dokument-Brücke.
abstract class ExternalDocumentChannel {
  /// Der Intent, mit dem die App kalt gestartet wurde (oder null).
  /// Wird nativ nur einmal ausgeliefert.
  Future<ExternalDocumentIntent?> takeInitialIntent();

  /// Neue Intents, während die App läuft (onNewIntent).
  Stream<ExternalDocumentIntent> get intents;

  /// Kopiert den Inhalt der URI in den App-Cache (mit Größenlimit).
  Future<ExternalDocumentContent> readIntentDocument(
    ExternalDocumentIntent intent,
  );

  /// Schreibt die Datei unter [localPath] in die Quell-URI zurück
  /// (nur mit Schreib-Grant möglich; sonst Fehler-Code `denied`).
  Future<void> writeBackToUri({
    required String uri,
    required String localPath,
  });
}

/// MethodChannel-Implementierung gegen MainActivity.
class MethodChannelExternalDocuments implements ExternalDocumentChannel {
  MethodChannelExternalDocuments();

  static const MethodChannel _methods =
      MethodChannel('de.umzugtresor.app/external_docs');
  static const EventChannel _events =
      EventChannel('de.umzugtresor.app/external_docs_events');

  ExternalDocumentIntent? _intentFrom(Object? raw) {
    if (raw is! Map) return null;
    final uri = raw['uri'];
    if (uri is! String || uri.isEmpty) return null;
    final action = raw['action'];
    return ExternalDocumentIntent(
      uri: uri,
      action: action is String ? action : 'android.intent.action.VIEW',
    );
  }

  @override
  Future<ExternalDocumentIntent?> takeInitialIntent() async {
    try {
      final raw = await _methods.invokeMethod<Object?>('takeInitialIntent');
      return _intentFrom(raw);
    } on PlatformException {
      // Sanitizing: Plattform-Details nie weiterreichen.
      throw ExternalDocumentChannelException('io');
    } on MissingPluginException {
      // Z. B. in Tests/Desktop ohne native Seite: kein Intent.
      return null;
    }
  }

  @override
  Stream<ExternalDocumentIntent> get intents {
    return _events.receiveBroadcastStream().map(_intentFrom).where(
          (intent) => intent != null,
        ).cast<ExternalDocumentIntent>();
  }

  @override
  Future<ExternalDocumentContent> readIntentDocument(
    ExternalDocumentIntent intent,
  ) async {
    try {
      final raw = await _methods.invokeMapMethod<String, Object?>(
        'readUri',
        {'uri': intent.uri},
      );
      if (raw == null) throw ExternalDocumentChannelException('io');
      final localPath = raw['localPath'];
      if (localPath is! String || localPath.isEmpty) {
        throw ExternalDocumentChannelException('io');
      }
      return ExternalDocumentContent(
        localPath: localPath,
        displayName: (raw['displayName'] as String?) ?? '',
        mimeType: (raw['mimeType'] as String?) ?? '',
        sizeBytes: (raw['sizeBytes'] as num?)?.toInt() ?? 0,
        canWriteBack: raw['canWriteBack'] == true,
      );
    } on PlatformException catch (e) {
      throw ExternalDocumentChannelException(_sanitizeCode(e.code));
    } on MissingPluginException {
      throw ExternalDocumentChannelException('unsupported');
    }
  }

  @override
  Future<void> writeBackToUri({
    required String uri,
    required String localPath,
  }) async {
    try {
      await _methods.invokeMethod<void>('writeUri', {
        'uri': uri,
        'localPath': localPath,
      });
    } on PlatformException catch (e) {
      throw ExternalDocumentChannelException(_sanitizeCode(e.code));
    } on MissingPluginException {
      throw ExternalDocumentChannelException('unsupported');
    }
  }

  /// Nur bekannte Codes durchlassen — alles andere wird `io`.
  static String _sanitizeCode(String code) {
    const known = {'too_large', 'not_found', 'denied', 'io', 'unsupported'};
    return known.contains(code) ? code : 'io';
  }
}
