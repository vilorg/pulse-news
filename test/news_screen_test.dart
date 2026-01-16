import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulsenews/l10n/app_localizations.dart';
import 'package:pulsenews/core/l10n/l10n.dart';
import 'package:pulsenews/core/l10n/locale_controller.dart';
import 'package:pulsenews/core/theme/theme_controller.dart';
import 'package:pulsenews/features/news/data/service/news_service.dart';
import 'package:pulsenews/features/news/presentation/controller/news_controller.dart';
import 'package:pulsenews/features/news/presentation/controller/news_state.dart';
import 'package:pulsenews/features/news/presentation/view/news_screen.dart';

class _FakeNewsService implements NewsService {
  _FakeNewsService(this._state);

  final Stream<NewsState> _state;

  @override
  Stream<NewsState> get state => _state;

  @override
  void search(String query) {}

  @override
  void dispose() {}
}

void main() {
  testWidgets('idle shows prompt', (tester) async {
    final service = _FakeNewsService(Stream<NewsState>.empty());
    final controller = NewsController(service: service);
    final themeController = ThemeController();
    final localeController = LocaleController();
    addTearDown(() {
      controller.dispose();
      themeController.dispose();
      localeController.dispose();
    });

    await tester.pumpWidget(
      _wrap(controller, themeController, localeController),
    );
    await tester.pump();

    expect(find.text('Введите тему и нажмите Поиск'), findsOneWidget);
  });

  testWidgets('empty shows not found', (tester) async {
    final service = _FakeNewsService(Stream<NewsState>.value(const NewsEmpty()));
    final controller = NewsController(service: service);
    final themeController = ThemeController();
    final localeController = LocaleController();
    addTearDown(() {
      controller.dispose();
      themeController.dispose();
      localeController.dispose();
    });

    await tester.pumpWidget(
      _wrap(controller, themeController, localeController),
    );
    await tester.pump();

    expect(find.text('Новости не найдены'), findsOneWidget);
  });
}

Widget _wrap(
  NewsController controller,
  ThemeController themeController,
  LocaleController localeController,
) {
  return MaterialApp(
    locale: const Locale('ru'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppL10n.supportedLocales,
    home: NewsScreen(
      controller: controller,
      themeController: themeController,
      localeController: localeController,
    ),
  );
}
