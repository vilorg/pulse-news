# PulseNews

Flutter Android-приложение для поиска новостей через API с группировкой по дате.


## Настройка
1) Скопируйте `.env.example` в `.env`.
2) Укажите `NEWS_API_KEY=ваш_ключ`.

## Запуск (flavors)
- Dev: `flutter run --flavor dev -t lib/main_dev.dart`
- Prod: `flutter run --flavor prod -t lib/main_prod.dart`

## Сборка APK
- `flutter build apk --release --flavor prod -t lib/main_prod.dart`
- Выходной файл: `build/app/outputs/flutter-apk/app-prod-release.apk`

## Тесты
- `flutter test`

## Локализация
- `en` и `ru` через Flutter gen-l10n.

## Тема
- Переключение светлой/темной темы из AppBar.
