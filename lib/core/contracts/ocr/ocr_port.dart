/// Port (Schnittstellen-Vertrag) für die spätere OCR —
/// Schnittstellen-Vorbereitung in Paket 4: vorbereitet, nicht gebaut.
///
/// Ausschließlich abstrakter Vertrag plus Eingabe-Wertetyp. Es gibt
/// bewusst KEINE Implementierung und KEINEN OCR-Aufruf in diesem
/// Paket; die spätere Implementierung arbeitet vollständig offline
/// auf dem Gerät (Engine und Sprachdaten als lokale Assets) — dieser
/// Vertrag braucht und erlaubt keinen Netzwerkzugriff.
library;

import 'dart:typed_data';

import 'ocr_models.dart';

/// Eine OCR-Eingabe: entweder eine Bilddatei bzw. eine als Bild
/// gerenderte PDF-Seite auf dem Gerät ([OcrInput.file]) oder
/// Bild-Bytes im Speicher ([OcrInput.bytes]). Genau eine der beiden
/// Quellen ist gesetzt; der Konstruktor erzwingt das.
class OcrInput {
  OcrInput.file({required String path, required this.languages})
    : filePath = path,
      imageBytes = null {
    _validate();
  }

  OcrInput.bytes({required Uint8List bytes, required this.languages})
    : filePath = null,
      imageBytes = bytes {
    _validate();
  }

  /// Absoluter Pfad der Bilddatei (Datei-Variante).
  final String? filePath;

  /// Bild-Bytes (Bytes-Variante).
  final Uint8List? imageBytes;

  /// Erkennungssprachen als Engine-Sprachcodes (z. B. `deu`, `eng`,
  /// `ara`). Das Folgepaket erkennt ein Dokument in genau den hier
  /// angegebenen Sprachen; die ehrlichen Grenzen (u. a. eine
  /// Hauptsprache pro Dokument) stehen im SPEC-Textvorschlag zu
  /// diesem Paket.
  final List<String> languages;

  void _validate() {
    if (languages.isEmpty) {
      throw ArgumentError('OCR braucht mindestens eine Sprache.');
    }
    if ((filePath == null) == (imageBytes == null)) {
      throw ArgumentError('OCR-Eingabe braucht genau eine Quelle.');
    }
  }
}

/// OCR-Port: erkennt Text in einem Bild und liefert das
/// hOCR-artige [OcrResult].
abstract interface class OcrPort {
  /// Sprachcodes, für die auf diesem Gerät Sprachdaten vorliegen
  /// (die Implementierung prüft ihre gebündelten Assets). Anfragen
  /// mit anderen Codes darf die Implementierung mit einem
  /// [ArgumentError] ablehnen statt still falsch zu erkennen.
  Future<List<String>> availableLanguages();

  /// Erkennt den Text der Eingabe. Die Implementierung arbeitet
  /// vollständig offline; Fehler (fehlende Datei, unlesbares Bild,
  /// fehlende Sprachdaten) meldet sie als Exception mit kuratierter,
  /// nutzerverständlicher Meldung — die Anzeige läuft wie überall
  /// über `lib/core/utils/user_error.dart`.
  Future<OcrResult> recognize(OcrInput input);
}
