// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'PulseNews';

  @override
  String get idlePrompt => 'Введите тему и нажмите Поиск';

  @override
  String get searchHint => 'Введите тему';

  @override
  String get searchHelper => 'Например: технологии, спорт, экономика';

  @override
  String get search => 'Поиск';

  @override
  String get newsNotFound => 'Новости не найдены';

  @override
  String get linkUnavailable => 'Ссылка недоступна';

  @override
  String get errorLoading => 'Ошибка загрузки';

  @override
  String get source => 'Источник';

  @override
  String get retry => 'Повторить';
}
