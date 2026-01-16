import 'package:flutter/material.dart';

class ThemeController {
  ThemeController({ThemeMode initialMode = ThemeMode.system})
      : mode = ValueNotifier<ThemeMode>(initialMode);

  final ValueNotifier<ThemeMode> mode;

  void toggle() {
    mode.value = mode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  void dispose() {
    mode.dispose();
  }
}
