// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Weather & Outfit Advisor';

  @override
  String get tabWeather => 'Погода';

  @override
  String get tabForecast => 'Прогноз';

  @override
  String get tabOutfit => 'Гардероб';

  @override
  String get tabMap => 'Карта';

  @override
  String get tabCities => 'Города';

  @override
  String get tabSettings => 'Опции';

  @override
  String get searchHint => 'Поиск города...';

  @override
  String get refreshWeather => 'Обновить погоду';

  @override
  String get offlineMode => 'Автономный режим (показаны кэшированные данные)';

  @override
  String get offlineModeBanner => 'Автономный режим — сохраненные данные';

  @override
  String get errorLoadingWeather => 'Ошибка загрузки погоды';

  @override
  String get retry => 'Повторить';

  @override
  String todayConditionSummary(String desc, String temp) {
    return 'Сегодня ожидается $desc, температура до $temp.';
  }

  @override
  String get currentLocation => 'Текущее место';

  @override
  String tempMaxShort(String temp) {
    return 'Макс.: $temp';
  }

  @override
  String tempMinShort(String temp) {
    return 'Мин.: $temp';
  }

  @override
  String get windLabel => 'ВЕТЕР';

  @override
  String windUnit(String speed) {
    return '$speed м/с';
  }

  @override
  String windGusts(String speed) {
    return 'Порывы до $speed м/с';
  }

  @override
  String get humidityLabel => 'ВЛАЖНОСТЬ';

  @override
  String dewPoint(String temp) {
    return 'Точка росы сейчас $temp°';
  }

  @override
  String get visibilityLabel => 'ВИДИМОСТЬ';

  @override
  String visibilityUnit(String distance) {
    return '$distance км';
  }

  @override
  String get visibilityIdeal => 'Идеальная видимость';

  @override
  String get visibilityModerate => 'Умеренная видимость';

  @override
  String get pressureLabel => 'ДАВЛЕНИЕ';

  @override
  String pressureUnit(String pressure) {
    return '$pressure гПа';
  }

  @override
  String get pressureNormal => 'Нормальное давление';

  @override
  String get nowLabel => 'Сейчас';

  @override
  String get stableWeatherSummary =>
      'В течение дня ожидается стабильная погода.';

  @override
  String get fiveDayForecast => 'ПРОГНОЗ НА 5 ДНЕЙ';

  @override
  String get todayLabel => 'Сегодня';

  @override
  String get hourlyChartSummary =>
      'Почасовой график температуры и вероятности осадков на 24 часа.';

  @override
  String get outfitCardTitle => 'РЕКОМЕНДАЦИЯ ПО ОДЕЖДЕ';

  @override
  String get moreDetails => 'Подробнее';

  @override
  String moreItemsHint(int count) {
    return '+$count ещё предмета — нажмите для полного списка';
  }

  @override
  String get loadWeatherFirst => 'Загрузите погоду на главном экране';

  @override
  String get whatToWearToday => 'Что надеть сегодня?';

  @override
  String get tipsOfTheDay => 'СОВЕТЫ ДНЯ';

  @override
  String get outfitCatHot => '🔥 ЖАРКАЯ ПОГОДА';

  @override
  String get outfitCatWarm => '☀️ ТЕПЛАЯ ПОГОДА';

  @override
  String get outfitCatMild => '🌤️ КОМФОРТНО';

  @override
  String get outfitCatCool => '🌬️ ПРОХЛАДНО';

  @override
  String get outfitCatCold => '❄️ МОРОЗНО';

  @override
  String get outfitCatVeryCold => '🥶 СИЛЬНЫЙ МОРОЗ';

  @override
  String get outfitCatRainy => '🌧️ ДОЖДЛИВО';

  @override
  String get outfitCatSnowy => '🌨️ СНЕГОПАД';

  @override
  String get outfitCatStormy => '⛈️ ШТОРМ / ГРОЗА';

  @override
  String get returnToCurrentCity => 'Вернуться к текущему городу';

  @override
  String coordinatesText(String lat, String lon) {
    return 'Широта: $lat, Долгота: $lon';
  }

  @override
  String get weatherShort => 'Погода';

  @override
  String get currentCityLegend => 'Текущий город';

  @override
  String get favoritesLegend => 'Избранные';

  @override
  String cityRemoved(String city) {
    return '$city удален из списка';
  }

  @override
  String get loading => 'Загрузка...';

  @override
  String maxMinTemp(String max, String min) {
    return 'Макс.: $max, Мин.: $min';
  }

  @override
  String get cityNameHint => 'Название города...';

  @override
  String get language => 'Язык интерфейса';

  @override
  String get russian => 'Русский';

  @override
  String get kazakh => 'Қазақша';

  @override
  String get english => 'English';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get profileAndSync => 'ПРОФИЛЬ И СИНХРОНИЗАЦИЯ';

  @override
  String get userDefaultName => 'Пользователь';

  @override
  String get guestMode => 'Гостевой режим';

  @override
  String get logout => 'Выйти';

  @override
  String get logoutTitle => 'Выход из аккаунта';

  @override
  String get logoutConfirm =>
      'Вы уверены, что хотите выйти? Локальные данные сохранятся.';

  @override
  String get themeTitle => 'ОФОРМЛЕНИЕ';

  @override
  String get appTheme => 'Тема приложения';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeAuto => 'Авто';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get unitsTitle => 'ЕДИНИЦЫ ИЗМЕРЕНИЯ';

  @override
  String get temperatureUnit => 'Температура';

  @override
  String get notificationsTitle => 'УВЕДОМЛЕНИЯ';

  @override
  String get dailyAdvice => 'Ежедневный совет';

  @override
  String get notificationTime => 'Время уведомления';

  @override
  String get aboutTitle => 'О ПРИЛОЖЕНИИ';

  @override
  String get appLabel => 'Приложение';

  @override
  String get versionLabel => 'Версия';

  @override
  String get weatherServerLabel => 'Метеосервер';

  @override
  String get cartographyLabel => 'Картография';

  @override
  String get systemServices => 'СИСТЕМНЫЕ СЕРВИСЫ';

  @override
  String get gpsStatus => 'Статус GPS модуля';

  @override
  String get gpsActive => 'Активен';

  @override
  String get gpsDisabled => 'Отключен';

  @override
  String get deviceModel => 'Устройство';

  @override
  String get vibrationTest => 'Тест виброотклика';

  @override
  String get checkButton => 'Проверить';

  @override
  String get crashlyticsTestButton => 'Тест отчёта Crashlytics';

  @override
  String get crashlyticsTestSent =>
      'Отчёт об ошибке отправлен в Firebase Crashlytics';

  @override
  String get emptyCities => 'Список городов пуст';

  @override
  String get addCity => 'Добавить город';

  @override
  String get cancel => 'Отмена';

  @override
  String get add => 'Добавить';

  @override
  String get loadWeather => 'Загрузить погоду';

  @override
  String get selectedPoint => 'Выбранная точка';

  @override
  String get detailedForecast => 'Подробный прогноз';

  @override
  String get chooseCity => 'Выберите город на главном экране';

  @override
  String get outfitRecommendations => 'Рекомендации по одежде';

  @override
  String get citiesTitle => 'Избранные города';

  @override
  String get loginSubtitle =>
      'Войдите, чтобы синхронизировать города и настройки';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get emailRequired => 'Введите email';

  @override
  String get emailInvalid => 'Введите корректный email';

  @override
  String get passwordLabel => 'ПАРОЛЬ';

  @override
  String get passwordRequired => 'Введите пароль';

  @override
  String get passwordMinLength => 'Пароль должен быть не менее 6 символов';

  @override
  String get loginButton => 'Войти';

  @override
  String get orDivider => 'или';

  @override
  String get signInWithGoogle => 'Войти с Google';

  @override
  String get noAccount => 'Нет аккаунта?';

  @override
  String get registerButton => 'Зарегистрироваться';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get registerSubtitle =>
      'Заполните данные для создания профиля в Firebase';

  @override
  String get nameLabel => 'ИМЯ';

  @override
  String get nameHint => 'Иван Иванов';

  @override
  String get nameRequired => 'Введите имя';

  @override
  String get passwordMinHint => 'Минимум 6 символов';

  @override
  String get confirmPasswordLabel => 'ПОДТВЕРЖДЕНИЕ ПАРОЛЯ';

  @override
  String get confirmPasswordHint => 'Повторите пароль';

  @override
  String get confirmPasswordRequired => 'Подтвердите пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт?';
}
