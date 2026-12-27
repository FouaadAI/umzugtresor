/// Stempel-Favoriten (Paket 3, PDF-Studio): Die Stempel-Engine
/// (`PdfProService.drawStamp`) kennt genau zwei Stempelfarben —
/// Rot für „Bezahlt"-artige Stempel und Grau. Favoriten speichern
/// deshalb Text + einen dieser beiden ARGB-Werte (so, wie sie die
/// Engine zeichnet); [stampFavoriteIsRed] bildet einen gespeicherten
/// Farbwert wieder auf die Engine-Wahl ab.
library;

/// ARGB des roten Stempels, wie ihn `drawStamp` zeichnet
/// (PdfColor(178, 34, 34)).
const int kStampRedArgb = 0xFFB22222;

/// ARGB des grauen Stempels, wie ihn `drawStamp` zeichnet
/// (PdfColor(90, 90, 90)).
const int kStampGrayArgb = 0xFF5A5A5A;

/// Ob ein gespeicherter Favoriten-Farbwert den roten Stempel meint.
/// Unbekannte Werte (z. B. aus späteren Versionen) werden ehrlich
/// über die Rot-Dominanz eingeordnet, statt zu raten: Rot gilt,
/// wenn der Rotkanal die anderen deutlich überragt.
bool stampFavoriteIsRed(int colorValue) {
  if (colorValue == kStampRedArgb) return true;
  if (colorValue == kStampGrayArgb) return false;
  final r = (colorValue >> 16) & 0xFF;
  final g = (colorValue >> 8) & 0xFF;
  final b = colorValue & 0xFF;
  return r > g + 20 && r > b + 20;
}

/// Der ARGB-Wert zur Engine-Wahl Rot/Grau.
int stampArgbFor({required bool red}) => red ? kStampRedArgb : kStampGrayArgb;
