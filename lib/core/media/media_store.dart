/// Medienablage im App-Dateisystem (Spezifikation §7): Dateien liegen unter
/// `media/<uuid>.<ext>`, Thumbnails unter media/thumbs/. Die DB speichert nur
/// relative Pfade + SHA-256, niemals BLOBs. Schreiben erfolgt atomar
/// (Temp-Datei + Rename), damit kein halb geschriebenes Foto zurückbleibt.
library;

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class MediaStore {
  MediaStore(this._root);

  final Directory _root;

  /// Wurzelverzeichnis der App-Daten (für Backup/Restore exponiert).
  Directory get root => _root;

  Directory get mediaDir => Directory(p.join(_root.path, 'media'));
  Directory get thumbsDir => Directory(p.join(_root.path, 'media', 'thumbs'));
  Directory get exportsDir => Directory(p.join(_root.path, 'exports'));

  /// Erzeugt eine Instanz auf Basis des App-Support-Verzeichnisses.
  static Future<MediaStore> create() async {
    final base = await getApplicationSupportDirectory();
    final store = MediaStore(Directory(p.join(base.path, 'umzugtresor')));
    await store.ensureDirs();
    return store;
  }

  Future<void> ensureDirs() async {
    await mediaDir.create(recursive: true);
    await thumbsDir.create(recursive: true);
    await exportsDir.create(recursive: true);
  }

  /// Absoluter Pfad zu einem relativen Medienpfad.
  String resolve(String relativePath) => p.join(_root.path, relativePath);

  /// Relativer Pfad für eine neue Mediendatei.
  String mediaRelativePath(String id, String extension) =>
      'media/$id.$extension';

  /// Relativer Pfad für ein Thumbnail.
  String thumbRelativePath(String id) => 'media/thumbs/$id.jpg';

  /// Schreibt Bytes atomar (Temp + Rename) und gibt den absoluten Pfad zurück.
  Future<File> writeAtomic(String relativePath, List<int> bytes) async {
    final target = File(resolve(relativePath));
    await target.parent.create(recursive: true);
    final tmp = File('${target.path}.tmp');
    await tmp.writeAsBytes(bytes, flush: true);
    return tmp.rename(target.path);
  }

  Future<List<int>> readBytes(String relativePath) =>
      File(resolve(relativePath)).readAsBytes();

  Future<bool> exists(String relativePath) =>
      File(resolve(relativePath)).exists();

  /// SHA-256 einer gespeicherten Datei (streamend, ohne alles zu laden).
  Future<String> sha256OfFile(String relativePath) async {
    final file = File(resolve(relativePath));
    final digest = await sha256.bind(file.openRead()).first;
    return digest.toString();
  }

  /// Löscht eine Datei, wenn vorhanden (Fehler werden nicht verschluckt,
  /// sondern als false gemeldet, damit der Aufrufer reagieren kann).
  Future<bool> deleteFile(String relativePath) async {
    final file = File(resolve(relativePath));
    if (await file.exists()) {
      await file.delete();
      return true;
    }
    return false;
  }

  /// Gesamtgröße aller Dateien unterhalb der Wurzel in Bytes.
  Future<int> totalSizeBytes() async {
    var total = 0;
    if (await _root.exists()) {
      await for (final entity in _root.list(recursive: true)) {
        if (entity is File) {
          total += await entity.length();
        }
      }
    }
    return total;
  }

  /// Alle relativen Dateipfade unter media/ (für Backup und Speicherprüfung).
  Future<List<String>> listMediaRelativePaths() async {
    final result = <String>[];
    if (await mediaDir.exists()) {
      await for (final entity in mediaDir.list(recursive: true)) {
        if (entity is File) {
          result.add(p.relative(entity.path, from: _root.path));
        }
      }
    }
    result.sort();
    return result;
  }
}
