# Отчёт по неделям 13–14

Дата проверки: 29.11.2026

## Неделя 13 — тестирование

- `flutter analyze` — пройден.
- `flutter test --coverage` — пройдено 59 тестов.
- Unit-тесты покрывают use case, модели, ViewModel, репозитории и platform channel.
- Widget-тесты покрывают поиск города, детали погоды и карточку рекомендации.
- Есть сквозной сценарий в `integration_test/app_test.dart`: запуск, навигация, настройки темы и добавление города в избранное.
- Покрытие строк: **54,57% (525/962)** по `coverage/lcov.info`, требование >40% выполнено.
- GitHub Actions проверяет форматирование, анализ, тесты, порог покрытия, integration-тест и сборку Android.

Примечание: integration-тест в CI запускается на Android Emulator. Локально нужно явно выбрать подключённое устройство, например `flutter test integration_test -d emulator-5554`.

## Неделя 14 — публикация

- Версия: `1.0.0+1`.
- Android release signing настроен через `android/key.properties`; keystore существует локально и исключён из Git.
- Иконки Android/iOS и splash-конфигурация присутствуют.
- Release-команда с обфускацией:

```bash
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols
```

- Firebase Core и Crashlytics подключены. В настройках есть действие отправки тестовой ошибки; фактическая доставка должна подтверждаться в Firebase Console на установленной release-сборке.
- Материалы магазина готовы: `docs/store/STORE_LISTING.md`, `PRIVACY_POLICY.md`, `FIREBASE_APP_DISTRIBUTION.md`, `APP_STORE_GUIDE.md`.
- Публикация в Google Play и App Store не выполнялась: аккаунта разработчика нет. Для сдачи используется подписанный AAB и APK через Firebase App Distribution.

## Команды сдачи

```bash
flutter test --coverage test/
flutter test integration_test -d windows
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols
flutter build apk --release --obfuscate --split-debug-info=build/symbols
```
