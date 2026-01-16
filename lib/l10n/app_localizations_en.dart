// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PulseNews';

  @override
  String get idlePrompt => 'Enter a topic and tap Search';

  @override
  String get searchHint => 'Type a topic';

  @override
  String get searchHelper => 'Example: tech, sports, economy';

  @override
  String get search => 'Search';

  @override
  String get newsNotFound => 'No news found';

  @override
  String get linkUnavailable => 'Link unavailable';

  @override
  String get errorLoading => 'Loading error';

  @override
  String get source => 'Source';

  @override
  String get retry => 'Retry';
}
