/// Farbwahl für PDF Studio (Paket C, Spezifikation §10.7): feste
/// Palette plus RGB-Regler als einfacher Farbwähler. Die Pipette
/// (Farbe aus dem Seiten-Render aufnehmen) sitzt in den Screens,
/// weil sie den gerenderten Seitenpuffer braucht.
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../app/l10n_ext.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/replacement_homogeneity.dart';

/// Pipette: Liest die Farbe eines Pixels aus einem gerenderten
/// Seiten-PNG (pdfx-Render). [x]/[y] sind Pixelkoordinaten im PNG.
/// Liefert null, wenn das Pixel außerhalb liegt oder das PNG nicht
/// gelesen werden kann.
Future<Color?> samplePngPixel(Uint8List pngBytes, int x, int y) async {
  final codec = await ui.instantiateImageCodec(pngBytes);
  try {
    final frame = await codec.getNextFrame();
    try {
      if (x < 0 || y < 0 || x >= frame.image.width || y >= frame.image.height) {
        return null;
      }
      final data = await frame.image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (data == null) return null;
      final offset = (y * frame.image.width + x) * 4;
      return Color.fromARGB(
        data.getUint8(offset + 3),
        data.getUint8(offset),
        data.getUint8(offset + 1),
        data.getUint8(offset + 2),
      );
    } finally {
      frame.image.dispose();
    }
  } finally {
    codec.dispose();
  }
}

/// Vorgegebene Farben für Abdecken/Ersetzen und Kompositions-Elemente.
const List<Color> pdfStudioPresetColors = [
  Colors.white,
  Colors.black,
  Colors.grey,
  Colors.red,
  Colors.blue,
  Colors.green,
  Colors.yellow,
];

/// Lokalisierte Bezeichnung einer vorgegebenen Farbe.
String pdfStudioPresetColorLabel(AppLocalizations l10n, Color color) {
  if (color == Colors.white) return l10n.pdfColorWhite;
  if (color == Colors.black) return l10n.pdfColorBlack;
  if (color == Colors.grey) return l10n.pdfColorGrey;
  if (color == Colors.red) return l10n.pdfColorRed;
  if (color == Colors.blue) return l10n.pdfColorBlue;
  if (color == Colors.green) return l10n.pdfColorGreen;
  if (color == Colors.yellow) return l10n.pdfColorYellow;
  return '';
}

/// Zeigt den Farbwähler (Palette + RGB-Regler) und liefert die
/// gewählte Farbe oder null bei Abbruch.
Future<Color?> showPdfStudioColorPicker(
  BuildContext context, {
  required Color initial,
}) {
  var red = (initial.r * 255).round();
  var green = (initial.g * 255).round();
  var blue = (initial.b * 255).round();
  return showDialog<Color>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        final current = Color.fromARGB(255, red, green, blue);
        Widget slider(String label, int value, ValueChanged<int> onChanged) {
          return Row(
            children: [
              SizedBox(width: 56, child: Text('$label: $value')),
              Expanded(
                child: Slider(
                  value: value.toDouble(),
                  min: 0,
                  max: 255,
                  divisions: 255,
                  onChanged: (v) => onChanged(v.round()),
                ),
              ),
            ],
          );
        }

        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.pdfColorChoose),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final preset in pdfStudioPresetColors)
                      ChoiceChip(
                        label: Text(pdfStudioPresetColorLabel(l10n, preset)),
                        selected: current == preset,
                        avatar: CircleAvatar(
                          backgroundColor: preset,
                          radius: 8,
                        ),
                        onSelected: (_) => setState(() {
                          red = (preset.r * 255).round();
                          green = (preset.g * 255).round();
                          blue = (preset.b * 255).round();
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: current,
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ),
                slider(l10n.pdfColorRed, red, (v) => setState(() => red = v)),
                slider(l10n.pdfColorGreen, green,
                    (v) => setState(() => green = v)),
                slider(l10n.pdfColorBlue, blue, (v) => setState(() => blue = v)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(current),
              child: Text(l10n.pdfApply),
            ),
          ],
        );
      },
    ),
  );
}

/// Bestätigungsdialog der Homogenitäts-Warnung (Paket 3): Zeigt die
/// Abweichungen des Ersatztexts vom Original und lässt den Nutzer
/// trotzdem ersetzen — kein hartes Blockieren. Liefert true, wenn
/// der Nutzer „Trotzdem ersetzen" wählt.
Future<bool> confirmReplacementHomogeneity(
  BuildContext context,
  ReplacementHomogeneity check,
) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.pdfReplaceNoticeableTitle),
      content: Text(
        context.l10n.pdfReplaceNoticeableBody(check.warningMessages.join('\n')),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.pdfReplaceAnyway),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Kleines Farbquadrat mit Rahmen (Vorschau einer gewählten Farbe).
class PdfStudioColorSwatch extends StatelessWidget {
  const PdfStudioColorSwatch({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
