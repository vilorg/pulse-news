import 'package:flutter/material.dart';

class AppColorScheme {
  static const Color seed = Color(0xFF0D3B66);
  static const Color accent = Color(0xFFFF9F43);

  static final ColorScheme light =
      ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.light,
      ).copyWith(
        secondary: accent,
        surface: const Color(0xFFF8F4EE),
        surfaceContainerHighest: const Color(0xFFEFE7DA),
        outlineVariant: const Color(0xFFD6CBB9),
      );

  static final ColorScheme dark =
      ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.dark,
      ).copyWith(
        secondary: accent,
        surface: const Color(0xFF10161D),
        surfaceContainerHighest: const Color(0xFF1B2530),
        outlineVariant: const Color(0xFF2C3A47),
      );
}
