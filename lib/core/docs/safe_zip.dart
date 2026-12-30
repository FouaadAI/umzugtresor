/// Gehärtetes ZIP-Lesen (Spezifikation §10.8): ZIP-Archive werden vor
/// jeder weiteren Verarbeitung gegen Zip-Slip-Namen und Zip-Bomben
/// geprüft — reines Dart über `archive`, ohne Flutter/IO.
///
/// Die geprüften Archive werden in dieser App nie auf die Platte
/// extrahiert (die Verarbeitung läuft vollständig im Speicher); die
/// Namensprüfung ist Defense-in-Depth für den Fall, dass ein Aufrufer
/// Einträge später doch einmal als Pfade verwendet. Die Größen- und
/// Verhältnisprüfungen laufen über die im Zentralverzeichnis des ZIP
/// deklarierten Größen (`ArchiveFile.size` bzw. die komprimierte Größe
/// des [ZipFile]) — eine Bombe wird also erkannt, bevor ein einziger
/// Eintrag dekomprimiert wird.
library;

import 'package:archive/archive.dart';

/// Fehler beim sicherheitsgeprüften Lesen einer ZIP-Datei.
class ZipGuardException implements Exception {
  ZipGuardException(this.message, {this.messageKey, this.messageArgs = const {}});
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20).
  final String? messageKey;
  final Map<String, Object> messageArgs;
  @override
  String toString() => 'ZipGuardException: $message';
}

/// Schutzgrenzen für [readZipSafely]. Die Standardwerte sind großzügig
/// bemessen (echte Dokumente der App bleiben weit darunter); sie sind
/// reine Schutzgrenzen gegen defekte oder bösartige Archive, keine
/// fachlichen Limits — jeder Wert ist über den Konstruktor ersetzbar.
class SafeZipLimits {
  const SafeZipLimits({
    this.maxEntries = 2000,
    this.maxTotalExpandedBytes = 100 * 1024 * 1024,
    this.maxEntryExpandedBytes = 64 * 1024 * 1024,
    this.maxCompressionRatio = 100,
  });

  /// Maximale Anzahl von Einträgen im Archiv.
  final int maxEntries;

  /// Maximale Summe der unkomprimierten Größen aller Einträge.
  final int maxTotalExpandedBytes;

  /// Maximale unkomprimierte Größe eines einzelnen Eintrags.
  final int maxEntryExpandedBytes;

  /// Maximales Verhältnis unkomprimierte : komprimierte Größe eines
  /// Eintrags. Geprüft wird nur bei Einträgen über 1 MB unkomprimiert,
  /// damit kleine Einträge (deren Verhältnis naturgemäß streut) nicht
  /// falsch anschlagen.
  final double maxCompressionRatio;
}

bool _isAsciiLetter(String ch) {
  final code = ch.codeUnitAt(0);
  return (code >= 0x41 && code <= 0x5A) || (code >= 0x61 && code <= 0x7A);
}

/// Prüft einen ZIP-Eintragsnamen auf Zip-Slip-Tauglichkeit. Unsicher
/// sind: leere Namen, absolute Pfade (`/…`, auch als UNC-`\\…` nach
/// Normalisierung), Windows-Laufwerkspfade (`C:…`) und jedes
/// Pfadsegment `..` — wobei Backslashes vorher zu `/` normalisiert
/// werden, damit `..\evil` nicht an der Segmentprüfung vorbeikommt.
bool isSafeZipEntryName(String name) {
  if (name.isEmpty) return false;
  if (name.startsWith('/')) return false;
  // Windows-Laufwerk: ein Buchstabe gefolgt von ':' (deckt C:\…, C:/…
  // und C:… ab).
  if (name.length >= 2 && name[1] == ':' && _isAsciiLetter(name[0])) {
    return false;
  }
  final normalized = name.replaceAll('\\', '/');
  if (normalized.startsWith('/')) return false;
  for (final segment in normalized.split('/')) {
    if (segment == '..') return false;
  }
  return true;
}

/// Dekodiert [bytes] als ZIP und prüft das Archiv gegen die
/// Schutzgrenzen in [limits]. Bei Verletzung wird eine
/// [ZipGuardException] mit sprechendem `messageKey` geworfen:
///
/// - `errZipInvalid` — kein gültiges ZIP,
/// - `errZipTooManyEntries` — mehr als [SafeZipLimits.maxEntries],
/// - `errZipUnsafeName` — Zip-Slip-verdächtiger Eintragsname,
/// - `errZipEntryTooLarge` — einzelner Eintrag zu groß,
/// - `errZipTooLarge` — Summe der Einträge zu groß,
/// - `errZipSuspiciousRatio` — verdächtiges Kompressionsverhältnis.
///
/// Rückgabe ist das dekodierte [Archive] (ZipDecoder mit `verify: true`).
Archive readZipSafely(List<int> bytes, {SafeZipLimits limits = const SafeZipLimits()}) {
  // Signatur-Vorprüfung: Ein ZIP beginnt immer mit 'PK' — der
  // ZipDecoder des archive-Pakets liefert für Fremd-Bytes sonst
  // still ein leeres Archiv statt eines Fehlers.
  if (bytes.length < 4 || bytes[0] != 0x50 || bytes[1] != 0x4B) {
    throw ZipGuardException(
      'Die Datei ist kein gültiges ZIP-Archiv.',
      messageKey: 'errZipInvalid',
    );
  }
  final Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(bytes, verify: true);
  } catch (_) {
    throw ZipGuardException(
      'Die Datei ist kein gültiges ZIP-Archiv.',
      messageKey: 'errZipInvalid',
    );
  }
  if (archive.length > limits.maxEntries) {
    throw ZipGuardException(
      'Das ZIP-Archiv enthält zu viele Einträge (${archive.length}, '
      'erlaubt: ${limits.maxEntries}).',
      messageKey: 'errZipTooManyEntries',
      messageArgs: {'count': archive.length, 'max': limits.maxEntries},
    );
  }
  var totalExpandedBytes = 0;
  for (final file in archive) {
    if (!isSafeZipEntryName(file.name)) {
      throw ZipGuardException(
        'Das ZIP-Archiv enthält einen unsicheren Eintragsnamen: ${file.name}',
        messageKey: 'errZipUnsafeName',
        messageArgs: {'name': file.name},
      );
    }
    // Verzeichniseinträge tragen keine Daten; ihre deklarierte Größe
    // ist 0, die folgenden Prüfungen wären wirkungslos.
    if (!file.isFile) continue;
    if (file.size > limits.maxEntryExpandedBytes) {
      throw ZipGuardException(
        'Der ZIP-Eintrag ${file.name} ist entpackt zu groß '
        '(${file.size} Bytes, erlaubt: ${limits.maxEntryExpandedBytes}).',
        messageKey: 'errZipEntryTooLarge',
        messageArgs: {
          'name': file.name,
          'size': file.size,
          'max': limits.maxEntryExpandedBytes,
        },
      );
    }
    totalExpandedBytes += file.size;
    if (totalExpandedBytes > limits.maxTotalExpandedBytes) {
      throw ZipGuardException(
        'Das ZIP-Archiv ist entpackt zu groß (über '
        '${limits.maxTotalExpandedBytes} Bytes).',
        messageKey: 'errZipTooLarge',
        messageArgs: {'max': limits.maxTotalExpandedBytes},
      );
    }
    // Kompressionsverhältnis: Die komprimierte Größe steht nur am
    // dekodierten ZipFile (Rohinhalt des Eintrags); ArchiveFile selbst
    // führt sie in archive 4.x nicht. Fremde Rohinhalte (kann nach dem
    // ZipDecoder nicht vorkommen) werden wie unkomprimiert behandelt.
    final rawContent = file.rawContent;
    final compressedSize = rawContent is ZipFile
        ? rawContent.compressedSize
        : file.size;
    const ratioMinEntryBytes = 1024 * 1024;
    if (compressedSize > 0 && file.size > ratioMinEntryBytes) {
      final ratio = file.size / compressedSize;
      if (ratio > limits.maxCompressionRatio) {
        throw ZipGuardException(
          'Der ZIP-Eintrag ${file.name} hat ein verdächtiges '
          'Kompressionsverhältnis (${ratio.toStringAsFixed(1)} : 1).',
          messageKey: 'errZipSuspiciousRatio',
          messageArgs: {
            'name': file.name,
            'ratio': ratio,
            'max': limits.maxCompressionRatio,
          },
        );
      }
    }
  }
  return archive;
}
