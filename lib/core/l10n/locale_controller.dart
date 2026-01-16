import 'package:flutter/material.dart';

class LocaleController {
  LocaleController({Locale initialLocale = const Locale('ru')})
      : locale = ValueNotifier<Locale>(initialLocale);

  final ValueNotifier<Locale> locale;

  bool get isRussian => locale.value.languageCode == 'ru';

  void toggle() {
    locale.value = isRussian ? const Locale('en') : const Locale('ru');
  }

  void dispose() {
    locale.dispose();
  }
}
