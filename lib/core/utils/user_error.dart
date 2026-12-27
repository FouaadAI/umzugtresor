/// Nutzer-sichtbare Fehlertexte (Spezifikation §10.14): Rohe
/// Exception-Texte und Stacktraces dürfen nie in Snackbars, Dialogen
/// oder Bannern landen — sie sind für Nutzer unverständlich und lassen
/// die App kaputt wirken (v1.5.1, Fehler 1: ein PlatformException-
/// Volltext beim Speichern, obwohl der Datensatz gespeichert war).
///
/// [userErrorText] bildet Fehler auf kurze, verständliche Meldungen ab:
/// - Kuratierte App-Fehler mit eigener deutscher Meldung
///   ([VaultException], [DocxTextException], [ImageProcessingException],
///   [ImageEditException], Listen-Fehler der Vorlagen-Engine) geben
///   ihre Meldung unverändert weiter — diese Texte sind bewusst für
///   Nutzer formuliert.
/// - Deutsche [ArgumentError]-Meldungen der App (Validierung) ebenfalls.
/// - Alles andere — insbesondere PlatformException-Texte mit
///   Java-Stacktrace, [FormatException], Datei-/Netzwerkfehler —
///   ergeben den kurzen
///   [fallback]. Der technische Fehler gehört nur ins interne Log
///   (debugPrint an der Aufrufstelle), nie in die UI.
library;

import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;

import '../crypto/vault_packer.dart';
import '../docs/docx_text.dart';
import '../media/image_edit.dart';
import '../media/image_pipeline.dart';
import '../templates/html_sanitizer.dart';
import '../templates/template_schema.dart';

/// Standard-Rückfalltext, wenn kein kuratierter Fehlertext vorliegt.
const String kGenericErrorText =
    'Das hat leider nicht geklappt. Bitte versuche es erneut.';

/// Kurzer, nutzbarer Fehlertext zu [error] — nie ein Roh-Stacktrace.
///
/// [fallback] ersetzt den generischen Text, wenn die Aufrufstelle einen
/// passenderen kurzen Hinweis hat (z. B. „Speichern fehlgeschlagen.").
String userErrorText(Object error, {String fallback = kGenericErrorText}) {
  // Technischer Fehler nur intern (Debug-Log), nie in der UI.
  if (kDebugMode) debugPrint('userErrorText: $error');
  if (error is VaultException) return error.message;
  if (error is DocxTextException) return error.message;
  if (error is ImageProcessingException) return error.message;
  if (error is ImageEditException) return error.message;
  if (error is TemplateSchemaException) {
    return error.errors.isEmpty ? fallback : error.errors.join(' ');
  }
  if (error is TemplateSecurityException) {
    return error.reasons.isEmpty ? fallback : error.reasons.join(' ');
  }
  if (error is ArgumentError) {
    final message = error.message;
    if (message is String && message.isNotEmpty && !_looksTechnical(message)) {
      return message;
    }
    return fallback;
  }
  return fallback;
}

/// Heuristik gegen technische Meldungen in ArgumentError-Texten:
/// Klassen-/Paketnamen, Java-/Dart-Stackspuren und Pfade gelten als
/// intern und werden nicht angezeigt.
bool _looksTechnical(String message) {
  if (message.length > 180) return true;
  const markers = [
    'Exception',
    'at ',
    '.dart',
    '.java',
    '.kt',
    'package:',
    'java.lang',
    'PlatformException',
    'Missing type parameter',
  ];
  return markers.any(message.contains);
}

/// Bequemlichkeits-Wrapper für die häufigste Form in Formularen:
/// Vorgang + „fehlgeschlagen." plus ggf. kuratierter Grund.
String operationFailedText(Object error, String operation) {
  final detail = userErrorText(error, fallback: '');
  if (detail.isEmpty) return '$operation fehlgeschlagen.';
  return '$operation fehlgeschlagen: $detail';
}

/// Basis-Meldung plus kuratierter Grund, falls vorhanden:
/// „Basis: Grund" — sonst nur die Basis-Meldung.
String errorWithDetail(Object error, String base) {
  final detail = userErrorText(error, fallback: '');
  return detail.isEmpty ? base : '$base: $detail';
}
