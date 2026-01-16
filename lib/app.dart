import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pulsenews/l10n/app_localizations.dart';

import 'core/l10n/l10n.dart';
import 'core/l10n/locale_controller.dart';
import 'core/theme/app_theme.dart';
import 'features/news/presentation/controller/news_controller.dart';
import 'core/theme/theme_controller.dart';
import 'features/news/presentation/view/news_screen.dart';

class App extends StatefulWidget {
  const App({super.key, required this.newsController});

  final NewsController newsController;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final ThemeController _themeController = ThemeController();
  late final LocaleController _localeController = LocaleController();

  @override
  void dispose() {
    _themeController.dispose();
    _localeController.dispose();
    widget.newsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeController.mode,
      builder: (context, mode, _) {
        return ValueListenableBuilder<Locale>(
          valueListenable: _localeController.locale,
          builder: (context, locale, _) {
            return MaterialApp(
              locale: locale,
              onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: mode,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppL10n.supportedLocales,
              home: NewsScreen(
                controller: widget.newsController,
                themeController: _themeController,
                localeController: _localeController,
              ),
            );
          },
        );
      },
    );
  }
}
