# Публикация приложения в Apple App Store (Руководство)

В соответствии с требованиями курса ниже приведено описание шагов для публикации приложения в магазине Apple App Store.

---

## Этапы публикации для iOS:

1. **Apple Developer Program:**
   - Регистрация в программе разработчиков Apple ($99/год).
   - Создание App ID в Apple Developer Portal с Bundle Identifier `com.example.weatherOutfitAdvisor`.

2. **Сертификаты и Provisioning Profiles:**
   - Выпуск сертификата `Apple Distribution Certificate`.
   - Создание профиля распространения `App Store Distribution Provisioning Profile`.

3. **Подготовка в Xcode:**
   - Открытие проекта `ios/Runner.xcworkspace`.
   - Настройка Signing & Capabilities (выбор команды разработчика и профиля подписи).
   - Добавление иконки приложения в `AppIcon` (Assets.xcassets) и LaunchScreen.
   - Заполнение разрешений в `Info.plist`:
     - `NSLocationWhenInUseUsageDescription` (доступ к геопозиции для погоды).

4. **Архивация и загрузка через Xcode:**
   - Выбор целевого устройства `Any iOS Device (arm64)`.
   - Выполнение `Product → Archive`.
   - Валидация сборки и выгрузка в `App Store Connect` (Distribute App).

5. **Тестирование TestFlight:**
   - Включение сборки в internal/external группы TestFlight для тестирования перед релизом.

6. **Оформление в App Store Connect:**
   - Заполнение метаданных: скриншоты для iPhone 6.7" и 6.5", описание, ключевые слова, ссылка на Privacy Policy.
   - Заполнение возрастной классификации и контактных данных.
   - Отправка на ревью (App Review).
