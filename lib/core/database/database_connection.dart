/// Stellt die Datenbankverbindung zur App-Datei her (Flutter-Schicht).
/// Die DB liegt im Application-Support-Verzeichnis; für das Backup wird
/// ein konsistenter Snapshot per VACUUM INTO erzeugt, nie die Live-Datei
/// kopiert, während geschrieben wird (Spezifikation §8.3).
library;

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'database.dart';

/// Dateiname der SQLite-Datenbank im App-Verzeichnis.
const String databaseFileName = 'umzugtresor.sqlite';

/// Öffnet (oder erzeugt) die App-Datenbank.
AppDatabase openAppDatabase() {
  final executor = LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    final folder = Directory(p.join(dir.path, 'umzugtresor'));
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    final file = File(p.join(folder.path, databaseFileName));
    return NativeDatabase.createInBackground(file);
  });
  return AppDatabase(executor);
}

/// Absoluter Pfad der Datenbankdatei (für Backup/Diagnose).
Future<String> appDatabaseFilePath() async {
  final dir = await getApplicationSupportDirectory();
  return p.join(dir.path, 'umzugtresor', databaseFileName);
}

/// Erzeugt einen konsistenten DB-Snapshot an [targetPath] (VACUUM INTO)
/// und gibt die Datei zurück. [db] muss geöffnet sein.
Future<File> createDatabaseSnapshot(AppDatabase db, String targetPath) async {
  final target = File(targetPath);
  if (await target.exists()) {
    await target.delete();
  }
  await target.parent.create(recursive: true);
  final escaped = targetPath.replaceAll("'", "''");
  await db.customStatement("VACUUM INTO '$escaped'");
  return target;
}
