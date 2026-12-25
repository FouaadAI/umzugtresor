/// Material-3-Theme (hell/dunkel) mit WCAG-AA-Kontrasten
/// (Spezifikation §11.1). Farbgebung: ruhiges Tiefblau als Seed, Fehler-
/// und Statusfarben werden immer zusätzlich mit Icon/Text kombiniert —
/// keine Information nur über Farbe.
library;

import 'package:flutter/material.dart';

const Color _seedColor = Color(0xFF1B5E7B);

ThemeData buildLightTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: _seedColor,
    brightness: Brightness.light,
  );
  return _baseTheme(scheme);
}

ThemeData buildDarkTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: _seedColor,
    brightness: Brightness.dark,
  );
  return _baseTheme(scheme);
}

ThemeData _baseTheme(ColorScheme scheme) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      filled: true,
    ),
    cardTheme: const CardThemeData(
      elevation: 1,
      margin: EdgeInsets.symmetric(vertical: 4),
    ),
    listTileTheme: const ListTileThemeData(
      minVerticalPadding: 10,
    ),
  );
}

/// Wandelt den gespeicherten Theme-Wert in einen ThemeMode um.
ThemeMode themeModeFromSetting(String? value) {
  switch (value) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
}
