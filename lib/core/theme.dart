import 'package:flutter/material.dart';

import 'constants.dart';

ThemeData buildAppTheme() {
  return ThemeData(
    colorScheme: const ColorScheme.light(
      primary: kPaletteDeepBlue,
      onPrimary: Colors.white,
      primaryContainer: kPalettePale,
      onPrimaryContainer: Color(0xff12365e),
      secondary: kPaletteBlue,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xffd9f0fb),
      onSecondaryContainer: Color(0xff12365e),
      tertiary: kPaletteSky,
      onTertiary: Color(0xff12365e),
      surface: kPaletteSurface,
      onSurface: Color(0xff172033),
      surfaceContainerHighest: Color(0xffe4f3fb),
      outline: Color(0xff7398ad),
      outlineVariant: Color(0xffa9cadb),
    ),
    scaffoldBackgroundColor: kPaletteSurface,
    appBarTheme: const AppBarTheme(
      backgroundColor: kPaletteSurface,
      foregroundColor: Color(0xff172033),
      surfaceTintColor: Colors.transparent,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: kPaletteDeepBlue,
        foregroundColor: Colors.white,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: kPalettePale),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: kPaletteDeepBlue, width: 2),
      ),
      prefixIconColor: kPaletteDeepBlue,
    ),
    useMaterial3: true,
  );
}
