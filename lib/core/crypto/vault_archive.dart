/// ZIP-Payload des Backups: Bauen, Prüfen (Zip-Slip, Größenlimits) und
/// Entpacken in den Speicher. Der Payload enthält manifest.json,
/// database.sqlite (konsistenter Snapshot) und media/… (Spezifikation §8.3).
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import 'vault_packer.dart';

/// Maximale Größe eines einzelnen ZIP-Eintrags beim Restore (Zip-Bomb-Schutz).
const int maxZipEntryBytes = 200 * 1024 * 1024;

/// Maximale Gesamtgröße aller entpackten Einträge.
const int maxZipTotalBytes = 2 * 1024 * 1024 * 1024;

/// Baut die ZIP-Bytes aus benannten Einträgen (deterministische Reihenfolge).
Uint8List buildPayloadZip(Map<String, List<int>> entries) {
  final archive = Archive();
  final names = entries.keys.toList()..sort();
  for (final name in names) {
    final data = entries[name]!;
    archive.addFile(ArchiveFile(name, data.length, data));
  }
  final encoded = ZipEncoder().encode(archive);
  return Uint8List.fromList(encoded);
}

/// Prüft einen Pfad aus dem ZIP: keine absoluten Pfade, keine ".."-
/// Traversal, keine Backslash-Tricks. Wirft [VaultCorruptedException].
void validateZipEntryPath(String name) {
  final normalized = name.replaceAll('\\', '/');
  if (normalized.isEmpty ||
      normalized.startsWith('/') ||
      normalized.contains(':') ||
      normalized.split('/').contains('..')) {
    throw VaultCorruptedException('Unsicherer Pfad im Backup: $name');
  }
}

/// Dekodiert und validiert einen ZIP-Payload vollständig im Speicher.
/// Gibt eine Map Pfad -> Bytes zurück. Wirft bei Zip-Slip, Duplikaten
/// oder Überschreitung der Größenlimits.
Map<String, Uint8List> extractPayloadZip(List<int> zipBytes) {
  final Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(zipBytes, verify: true);
  } catch (_) {
    throw VaultCorruptedException('Backup-Archiv ist beschädigt.');
  }
  final result = <String, Uint8List>{};
  var total = 0;
  for (final file in archive) {
    if (!file.isFile) continue;
    validateZipEntryPath(file.name);
    if (result.containsKey(file.name)) {
      throw VaultCorruptedException('Doppelter Eintrag im Backup: ${file.name}');
    }
    final content = file.content as List<int>;
    if (content.length > maxZipEntryBytes) {
      throw VaultCorruptedException('Eintrag im Backup ist zu groß: ${file.name}');
    }
    total += content.length;
    if (total > maxZipTotalBytes) {
      throw VaultCorruptedException('Backup ist entpackt zu groß.');
    }
    result[file.name] = Uint8List.fromList(content);
  }
  if (result.isEmpty) {
    throw VaultCorruptedException('Backup-Archiv ist leer.');
  }
  return result;
}

/// Liest das innere manifest.json des ZIP-Payloads.
Map<String, dynamic> readPayloadManifest(Map<String, Uint8List> entries) {
  final raw = entries['manifest.json'];
  if (raw == null) {
    throw VaultCorruptedException('manifest.json fehlt im Backup.');
  }
  try {
    return jsonDecode(utf8.decode(raw)) as Map<String, dynamic>;
  } catch (_) {
    throw VaultCorruptedException('manifest.json im Backup ist beschädigt.');
  }
}
