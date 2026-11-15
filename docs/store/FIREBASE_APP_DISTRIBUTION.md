# Инструкция по тестированию и распространению через Firebase App Distribution

Для проектов без платного аккаунта разработчика Google Play ($25) официальным стандартом сдачи и тестирования является **Firebase App Distribution**.

---

## Шаги раздачи приложения через Firebase App Distribution:

### 1. Подготовка сборки
Соберите релизную версию приложения:
```bash
flutter build apk --release
# либо AAB бандл:
flutter build appbundle --release
```

### 2. Загрузка в Firebase Console
1. Откройте [Firebase Console](https://console.firebase.google.com/) и выберите проект `weather-outfit-advisor`.
2. В боковом меню перейдите в раздел **Release & Monitor** → **App Distribution**.
3. Перетащите файл `build/app/outputs/flutter-apk/app-release.apk` в окно загрузки.
4. Добавьте группу тестировщиков (например, email преподавателя или свою почту).
5. Нажмите **Раздать (Distribute)**.

### 3. Установка на устройство тестировщика
- Тестировщик получает приглашение на email.
- Устанавливает утилиту **App Tester** от Google и скачивает приложение в один клик без загрузки в Google Play Store.
