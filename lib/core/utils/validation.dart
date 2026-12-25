/// Eingabevalidierung und Plausibilitätsregeln (reines Dart).
library;

/// Ergebnis der Zähler-Plausibilitätsprüfung.
enum MeterCheckResult {
  /// Neuer Wert ist plausibel (>= alter Wert oder kein alter Wert vorhanden).
  plausible,

  /// Neuer Wert ist kleiner als der alte: harte Warnung, Speichern nur
  /// nach ausdrücklicher Bestätigung (Spezifikation Modul Übergabe).
  decreasedNeedsConfirmation,
}

/// Prüft einen Zählerstand gegen den vorherigen Stand.
MeterCheckResult checkMeterReading({
  required double? previousValue,
  required double currentValue,
}) {
  if (previousValue != null && currentValue < previousValue) {
    return MeterCheckResult.decreasedNeedsConfirmation;
  }
  return MeterCheckResult.plausible;
}

/// Parst einen Zählerstand; Komma und Punkt werden beide als
/// Dezimaltrennzeichen akzeptiert (Spezifikation §4.5).
double? parseMeterValue(String input) {
  var s = input.trim().replaceAll(' ', '');
  if (s.isEmpty) return null;
  if (s.contains(',') && s.contains('.')) {
    // "1.234,5" -> Tausenderpunkt entfernen
    s = s.replaceAll('.', '').replaceAll(',', '.');
  } else {
    s = s.replaceAll(',', '.');
  }
  final v = double.tryParse(s);
  if (v == null || v.isNaN || v.isInfinite || v < 0) return null;
  return v;
}

/// Kanonische Zahlendarstellung für Hash-Input und Exporte:
/// ganze Zahlen ohne Nachkommastellen, sonst kürzeste exakte Dezimalform.
String canonicalNumber(num value) {
  if (value is int) return value.toString();
  final d = value.toDouble();
  if (d == d.truncateToDouble() && d.abs() < 9007199254740992) {
    return d.toInt().toString();
  }
  return d.toString();
}

/// Passwortregeln für das Backup (Spezifikation §8.2):
/// mindestens 10 Zeichen. Gibt eine Fehlermeldung oder null zurück.
String? validateBackupPassword(String password) {
  if (password.length < 10) {
    return 'Das Passwort muss mindestens 10 Zeichen lang sein.';
  }
  return null;
}

/// Einfache Passwortstärke 0..4 für die Anzeige (Länge + Zeichenklassen).
int passwordStrength(String password) {
  var score = 0;
  if (password.length >= 10) score++;
  if (password.length >= 14) score++;
  var classes = 0;
  if (RegExp(r'[a-z]').hasMatch(password)) classes++;
  if (RegExp(r'[A-Z]').hasMatch(password)) classes++;
  if (RegExp(r'[0-9]').hasMatch(password)) classes++;
  if (RegExp(r'[^a-zA-Z0-9]').hasMatch(password)) classes++;
  if (classes >= 3) score++;
  if (classes >= 4) score++;
  return score > 4 ? 4 : score;
}

/// Prüft, ob ein Text leer/whitespace ist.
bool isBlank(String? s) => s == null || s.trim().isEmpty;
