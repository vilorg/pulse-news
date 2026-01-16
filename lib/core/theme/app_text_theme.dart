import 'package:flutter/material.dart';

class AppTextTheme {
  static const String fontFamily = 'Manrope';

  static TextTheme apply(TextTheme base) {
    final themed = base.apply(fontFamily: fontFamily);
    return themed.copyWith(
      titleLarge: themed.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: themed.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      bodyLarge: themed.bodyLarge?.copyWith(height: 1.45),
      bodyMedium: themed.bodyMedium?.copyWith(height: 1.45),
      labelLarge: themed.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}
