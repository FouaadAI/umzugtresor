/// Text-Kodierung für externe Textdokumente (Spezifikation §10.8,
/// Dokument- & Tabellen-System): Bytes ⇄ Text mit BOM-Erkennung,
/// Kodierungs-Erhalt und Zeilenenden-Erhalt — reines Dart über
/// `dart:convert`, ohne Flutter/IO, damit die Logik im Harness
/// unit-testbar ist.
///
/// Unterstützte Kodierungen: UTF-8 (mit/ohne BOM), UTF-16 LE/BE (über
/// BOM erkannt), Latin-1 als Rückfall, wenn die Bytes kein gültiges
/// UTF-8 sind. Ehrliche Grenze: `dart:convert` kennt nur Latin-1
/// (ISO-8859-1); die in Windows-1252 auf den Codepunkten 0x80–0x9F
/// liegenden Zeichen (z. B. „ “ ” €) werden beim Latin-1-Rückfall
/// NICHT korrekt abgebildet — sie erscheinen als Steuerzeichen. Eine
/// echte Windows-1252-Tabelle wäre eine eigene Kodierung und ist hier
/// bewusst nicht vorgetäuscht.
///
/// Zeilenenden: Der dekodierte Text wird immer auf '\n' normalisiert
/// (CRLF und einsame '\r' — altes Mac-Format — werden zu '\n'); das
/// erkannte ursprüngliche Zeilenende steht in [DecodedText.lineEnding]
/// und wird beim Kodieren wiederhergestellt.
library;

import 'dart:convert';

/// Von [TextCodec] unterstützte Kodierungen.
enum TextEncoding { utf8, utf16le, utf16be, latin1 }

/// Ergebnis des Dekodierens: normalisierter Text plus alle Angaben,
/// die nötig sind, um die Datei später in derselben Kodierung, mit
/// demselben BOM-Verhalten und denselben Zeilenenden wieder zu
/// schreiben (Kodierungs-Erhalt beim Speichern).
class DecodedText {
  DecodedText({
    required this.text,
    required this.encoding,
    required this.hadBom,
    required this.lineEnding,
  });

  /// Dekodierter Text, Zeilenenden auf '\n' normalisiert.
  final String text;

  /// Erkannte Kodierung der Ausgangs-Bytes.
  final TextEncoding encoding;

  /// Ob die Ausgangs-Bytes mit einer Byte Order Mark begannen.
  final bool hadBom;

  /// Erkanntes Zeilenende: '\n' oder '\r\n'.
  final String lineEnding;
}

/// Fehler beim Dekodieren oder Kodieren von Text.
class TextCodecException implements Exception {
  TextCodecException(
    this.message, {
    this.messageKey,
    this.messageArgs = const {},
  });
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20).
  final String? messageKey;
  final Map<String, Object> messageArgs;
  @override
  String toString() => 'TextCodecException: $message';
}

/// Kodiert und dekodiert Textdokumente unter Erhalt von Kodierung,
/// BOM und Zeilenende.
class TextCodec {
  TextCodec._();

  /// Anzeigename einer Kodierung (z. B. für die UI-Auswahl).
  static String encodingLabel(TextEncoding e) {
    switch (e) {
      case TextEncoding.utf8:
        return 'UTF-8';
      case TextEncoding.utf16le:
        return 'UTF-16 LE';
      case TextEncoding.utf16be:
        return 'UTF-16 BE';
      case TextEncoding.latin1:
        return 'Latin-1 (Windows-1252)';
    }
  }

  /// Dekodiert [bytes] zu einem [DecodedText].
  ///
  /// Reihenfolge: BOM-Sniffing (EF BB BF → UTF-8, FF FE → UTF-16 LE,
  /// FE FF → UTF-16 BE); ohne BOM striktes UTF-8, bei
  /// [FormatException] Latin-1 als Rückfall. Eine ungerade Bytezahl
  /// bei UTF-16 wirft eine [TextCodecException]. Eine leere
  /// Byte-Liste ergibt UTF-8 mit leerem Text.
  static DecodedText decode(List<int> bytes) {
    if (bytes.isEmpty) {
      return DecodedText(
        text: '',
        encoding: TextEncoding.utf8,
        hadBom: false,
        lineEnding: '\n',
      );
    }
    if (bytes.length >= 3 &&
        bytes[0] == 0xEF &&
        bytes[1] == 0xBB &&
        bytes[2] == 0xBF) {
      final String raw;
      try {
        raw = utf8.decode(bytes.sublist(3), allowMalformed: false);
      } on FormatException {
        throw TextCodecException(
          'Die Datei trägt ein UTF-8-BOM, ist aber kein gültiges UTF-8.',
          messageKey: 'errTextInvalidUtf8',
        );
      }
      return _finish(raw, TextEncoding.utf8, true);
    }
    if (bytes.length >= 2 && bytes[0] == 0xFF && bytes[1] == 0xFE) {
      return _finish(
        _decodeUtf16(bytes.sublist(2), littleEndian: true),
        TextEncoding.utf16le,
        true,
      );
    }
    if (bytes.length >= 2 && bytes[0] == 0xFE && bytes[1] == 0xFF) {
      return _finish(
        _decodeUtf16(bytes.sublist(2), littleEndian: false),
        TextEncoding.utf16be,
        true,
      );
    }
    try {
      return _finish(
        utf8.decode(bytes, allowMalformed: false),
        TextEncoding.utf8,
        false,
      );
    } on FormatException {
      // Kein gültiges UTF-8 → Latin-1-Rückfall (Grenze siehe
      // Bibliotheks-Kommentar: Windows-1252-Zeichen 0x80–0x9F werden
      // nicht alle korrekt abgebildet).
      return _finish(latin1.decode(bytes), TextEncoding.latin1, false);
    }
  }

  /// Normalisiert die Zeilenenden von [raw] auf '\n' und verpackt das
  /// Ergebnis samt erkanntem Zeilenende. CRLF gilt als erkannt, sobald
  /// es mindestens einmal vorkommt; einsame '\r' zählen als '\n'.
  static DecodedText _finish(String raw, TextEncoding encoding, bool hadBom) {
    final lineEnding = raw.contains('\r\n') ? '\r\n' : '\n';
    final normalized = raw.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    return DecodedText(
      text: normalized,
      encoding: encoding,
      hadBom: hadBom,
      lineEnding: lineEnding,
    );
  }

  /// Dekodiert UTF-16-Bytes über ihre 16-Bit-Worte. Surrogat-Paare
  /// (z. B. Emoji) bleiben als zwei Code-Einheiten erhalten und fügen
  /// sich in der Dart-Zeichenkette wieder zum Zeichen zusammen.
  static String _decodeUtf16(List<int> bytes, {required bool littleEndian}) {
    if (bytes.length.isOdd) {
      throw TextCodecException(
        'UTF-16-Daten haben eine ungerade Bytezahl (${bytes.length}).',
        messageKey: 'errTextOddUtf16Length',
        messageArgs: {'length': bytes.length},
      );
    }
    final units = List<int>.filled(bytes.length ~/ 2, 0);
    for (var i = 0; i < units.length; i++) {
      final first = bytes[i * 2];
      final second = bytes[i * 2 + 1];
      units[i] = littleEndian
          ? (first | (second << 8))
          : ((first << 8) | second);
    }
    return String.fromCharCodes(units);
  }

  /// Kodiert [text] in der Kodierung, mit dem BOM-Verhalten und mit
  /// den Zeilenenden von [original] (Umkehrung von [decode]).
  ///
  /// Das BOM wird nur geschrieben, wenn [DecodedText.hadBom] gesetzt
  /// ist — auch bei UTF-16. Zeilenenden im Text ('\n', '\r\n' oder
  /// '\r') werden zuerst normalisiert und dann einheitlich als
  /// [DecodedText.lineEnding] geschrieben. Zeichen, die in Latin-1
  /// nicht darstellbar sind, werfen eine [TextCodecException] statt
  /// still ersetzt zu werden.
  static List<int> encode(DecodedText original, String text) {
    final normalized = text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final converted = original.lineEnding == '\r\n'
        ? normalized.replaceAll('\n', '\r\n')
        : normalized;
    switch (original.encoding) {
      case TextEncoding.utf8:
        return [
          if (original.hadBom) ...[0xEF, 0xBB, 0xBF],
          ...utf8.encode(converted),
        ];
      case TextEncoding.utf16le:
        return _encodeUtf16(converted, littleEndian: true, bom: original.hadBom);
      case TextEncoding.utf16be:
        return _encodeUtf16(
          converted,
          littleEndian: false,
          bom: original.hadBom,
        );
      case TextEncoding.latin1:
        try {
          return latin1.encode(converted);
        } on FormatException {
          throw TextCodecException(
            'Der Text enthält Zeichen, die in Latin-1 nicht darstellbar sind.',
            messageKey: 'errTextNotLatin1Encodable',
          );
        }
    }
  }

  /// Kodiert eine Zeichenkette als UTF-16-Code-Einheiten in der
  /// gewünschten Byte-Reihenfolge, optional mit vorangestelltem BOM.
  static List<int> _encodeUtf16(
    String text, {
    required bool littleEndian,
    required bool bom,
  }) {
    final out = <int>[if (bom) ...(littleEndian ? [0xFF, 0xFE] : [0xFE, 0xFF])];
    for (final unit in text.codeUnits) {
      if (littleEndian) {
        out.add(unit & 0xFF);
        out.add((unit >> 8) & 0xFF);
      } else {
        out.add((unit >> 8) & 0xFF);
        out.add(unit & 0xFF);
      }
    }
    return out;
  }
}
