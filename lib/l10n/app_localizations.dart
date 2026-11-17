import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('kk'),
    Locale('ru')
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Weather & Outfit Advisor'**
  String get appTitle;

  /// No description provided for @tabWeather.
  ///
  /// In ru, this message translates to:
  /// **'Погода'**
  String get tabWeather;

  /// No description provided for @tabForecast.
  ///
  /// In ru, this message translates to:
  /// **'Прогноз'**
  String get tabForecast;

  /// No description provided for @tabOutfit.
  ///
  /// In ru, this message translates to:
  /// **'Гардероб'**
  String get tabOutfit;

  /// No description provided for @tabMap.
  ///
  /// In ru, this message translates to:
  /// **'Карта'**
  String get tabMap;

  /// No description provided for @tabCities.
  ///
  /// In ru, this message translates to:
  /// **'Города'**
  String get tabCities;

  /// No description provided for @tabSettings.
  ///
  /// In ru, this message translates to:
  /// **'Опции'**
  String get tabSettings;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Поиск города...'**
  String get searchHint;

  /// No description provided for @refreshWeather.
  ///
  /// In ru, this message translates to:
  /// **'Обновить погоду'**
  String get refreshWeather;

  /// No description provided for @offlineMode.
  ///
  /// In ru, this message translates to:
  /// **'Автономный режим (показаны кэшированные данные)'**
  String get offlineMode;

  /// No description provided for @offlineModeBanner.
  ///
  /// In ru, this message translates to:
  /// **'Автономный режим — сохраненные данные'**
  String get offlineModeBanner;

  /// No description provided for @errorLoadingWeather.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка загрузки погоды'**
  String get errorLoadingWeather;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;

  /// No description provided for @todayConditionSummary.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня ожидается {desc}, температура до {temp}.'**
  String todayConditionSummary(String desc, String temp);

  /// No description provided for @currentLocation.
  ///
  /// In ru, this message translates to:
  /// **'Текущее место'**
  String get currentLocation;

  /// No description provided for @tempMaxShort.
  ///
  /// In ru, this message translates to:
  /// **'Макс.: {temp}'**
  String tempMaxShort(String temp);

  /// No description provided for @tempMinShort.
  ///
  /// In ru, this message translates to:
  /// **'Мин.: {temp}'**
  String tempMinShort(String temp);

  /// No description provided for @windLabel.
  ///
  /// In ru, this message translates to:
  /// **'ВЕТЕР'**
  String get windLabel;

  /// No description provided for @windUnit.
  ///
  /// In ru, this message translates to:
  /// **'{speed} м/с'**
  String windUnit(String speed);

  /// No description provided for @windGusts.
  ///
  /// In ru, this message translates to:
  /// **'Порывы до {speed} м/с'**
  String windGusts(String speed);

  /// No description provided for @humidityLabel.
  ///
  /// In ru, this message translates to:
  /// **'ВЛАЖНОСТЬ'**
  String get humidityLabel;

  /// No description provided for @dewPoint.
  ///
  /// In ru, this message translates to:
  /// **'Точка росы сейчас {temp}°'**
  String dewPoint(String temp);

  /// No description provided for @visibilityLabel.
  ///
  /// In ru, this message translates to:
  /// **'ВИДИМОСТЬ'**
  String get visibilityLabel;

  /// No description provided for @visibilityUnit.
  ///
  /// In ru, this message translates to:
  /// **'{distance} км'**
  String visibilityUnit(String distance);

  /// No description provided for @visibilityIdeal.
  ///
  /// In ru, this message translates to:
  /// **'Идеальная видимость'**
  String get visibilityIdeal;

  /// No description provided for @visibilityModerate.
  ///
  /// In ru, this message translates to:
  /// **'Умеренная видимость'**
  String get visibilityModerate;

  /// No description provided for @pressureLabel.
  ///
  /// In ru, this message translates to:
  /// **'ДАВЛЕНИЕ'**
  String get pressureLabel;

  /// No description provided for @pressureUnit.
  ///
  /// In ru, this message translates to:
  /// **'{pressure} гПа'**
  String pressureUnit(String pressure);

  /// No description provided for @pressureNormal.
  ///
  /// In ru, this message translates to:
  /// **'Нормальное давление'**
  String get pressureNormal;

  /// No description provided for @nowLabel.
  ///
  /// In ru, this message translates to:
  /// **'Сейчас'**
  String get nowLabel;

  /// No description provided for @stableWeatherSummary.
  ///
  /// In ru, this message translates to:
  /// **'В течение дня ожидается стабильная погода.'**
  String get stableWeatherSummary;

  /// No description provided for @fiveDayForecast.
  ///
  /// In ru, this message translates to:
  /// **'ПРОГНОЗ НА 5 ДНЕЙ'**
  String get fiveDayForecast;

  /// No description provided for @todayLabel.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get todayLabel;

  /// No description provided for @hourlyChartSummary.
  ///
  /// In ru, this message translates to:
  /// **'Почасовой график температуры и вероятности осадков на 24 часа.'**
  String get hourlyChartSummary;

  /// No description provided for @outfitCardTitle.
  ///
  /// In ru, this message translates to:
  /// **'РЕКОМЕНДАЦИЯ ПО ОДЕЖДЕ'**
  String get outfitCardTitle;

  /// No description provided for @moreDetails.
  ///
  /// In ru, this message translates to:
  /// **'Подробнее'**
  String get moreDetails;

  /// No description provided for @moreItemsHint.
  ///
  /// In ru, this message translates to:
  /// **'+{count} ещё предмета — нажмите для полного списка'**
  String moreItemsHint(int count);

  /// No description provided for @loadWeatherFirst.
  ///
  /// In ru, this message translates to:
  /// **'Загрузите погоду на главном экране'**
  String get loadWeatherFirst;

  /// No description provided for @whatToWearToday.
  ///
  /// In ru, this message translates to:
  /// **'Что надеть сегодня?'**
  String get whatToWearToday;

  /// No description provided for @tipsOfTheDay.
  ///
  /// In ru, this message translates to:
  /// **'СОВЕТЫ ДНЯ'**
  String get tipsOfTheDay;

  /// No description provided for @outfitCatHot.
  ///
  /// In ru, this message translates to:
  /// **'🔥 ЖАРКАЯ ПОГОДА'**
  String get outfitCatHot;

  /// No description provided for @outfitCatWarm.
  ///
  /// In ru, this message translates to:
  /// **'☀️ ТЕПЛАЯ ПОГОДА'**
  String get outfitCatWarm;

  /// No description provided for @outfitCatMild.
  ///
  /// In ru, this message translates to:
  /// **'🌤️ КОМФОРТНО'**
  String get outfitCatMild;

  /// No description provided for @outfitCatCool.
  ///
  /// In ru, this message translates to:
  /// **'🌬️ ПРОХЛАДНО'**
  String get outfitCatCool;

  /// No description provided for @outfitCatCold.
  ///
  /// In ru, this message translates to:
  /// **'❄️ МОРОЗНО'**
  String get outfitCatCold;

  /// No description provided for @outfitCatVeryCold.
  ///
  /// In ru, this message translates to:
  /// **'🥶 СИЛЬНЫЙ МОРОЗ'**
  String get outfitCatVeryCold;

  /// No description provided for @outfitCatRainy.
  ///
  /// In ru, this message translates to:
  /// **'🌧️ ДОЖДЛИВО'**
  String get outfitCatRainy;

  /// No description provided for @outfitCatSnowy.
  ///
  /// In ru, this message translates to:
  /// **'🌨️ СНЕГОПАД'**
  String get outfitCatSnowy;

  /// No description provided for @outfitCatStormy.
  ///
  /// In ru, this message translates to:
  /// **'⛈️ ШТОРМ / ГРОЗА'**
  String get outfitCatStormy;

  /// No description provided for @returnToCurrentCity.
  ///
  /// In ru, this message translates to:
  /// **'Вернуться к текущему городу'**
  String get returnToCurrentCity;

  /// No description provided for @coordinatesText.
  ///
  /// In ru, this message translates to:
  /// **'Широта: {lat}, Долгота: {lon}'**
  String coordinatesText(String lat, String lon);

  /// No description provided for @weatherShort.
  ///
  /// In ru, this message translates to:
  /// **'Погода'**
  String get weatherShort;

  /// No description provided for @currentCityLegend.
  ///
  /// In ru, this message translates to:
  /// **'Текущий город'**
  String get currentCityLegend;

  /// No description provided for @favoritesLegend.
  ///
  /// In ru, this message translates to:
  /// **'Избранные'**
  String get favoritesLegend;

  /// No description provided for @cityRemoved.
  ///
  /// In ru, this message translates to:
  /// **'{city} удален из списка'**
  String cityRemoved(String city);

  /// No description provided for @loading.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка...'**
  String get loading;

  /// No description provided for @maxMinTemp.
  ///
  /// In ru, this message translates to:
  /// **'Макс.: {max}, Мин.: {min}'**
  String maxMinTemp(String max, String min);

  /// No description provided for @cityNameHint.
  ///
  /// In ru, this message translates to:
  /// **'Название города...'**
  String get cityNameHint;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык интерфейса'**
  String get language;

  /// No description provided for @russian.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get russian;

  /// No description provided for @kazakh.
  ///
  /// In ru, this message translates to:
  /// **'Қазақша'**
  String get kazakh;

  /// No description provided for @english.
  ///
  /// In ru, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @settingsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settingsTitle;

  /// No description provided for @profileAndSync.
  ///
  /// In ru, this message translates to:
  /// **'ПРОФИЛЬ И СИНХРОНИЗАЦИЯ'**
  String get profileAndSync;

  /// No description provided for @userDefaultName.
  ///
  /// In ru, this message translates to:
  /// **'Пользователь'**
  String get userDefaultName;

  /// No description provided for @guestMode.
  ///
  /// In ru, this message translates to:
  /// **'Гостевой режим'**
  String get guestMode;

  /// No description provided for @logout.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logout;

  /// No description provided for @logoutTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выход из аккаунта'**
  String get logoutTitle;

  /// No description provided for @logoutConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Вы уверены, что хотите выйти? Локальные данные сохранятся.'**
  String get logoutConfirm;

  /// No description provided for @themeTitle.
  ///
  /// In ru, this message translates to:
  /// **'ОФОРМЛЕНИЕ'**
  String get themeTitle;

  /// No description provided for @appTheme.
  ///
  /// In ru, this message translates to:
  /// **'Тема приложения'**
  String get appTheme;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeAuto.
  ///
  /// In ru, this message translates to:
  /// **'Авто'**
  String get themeAuto;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @unitsTitle.
  ///
  /// In ru, this message translates to:
  /// **'ЕДИНИЦЫ ИЗМЕРЕНИЯ'**
  String get unitsTitle;

  /// No description provided for @temperatureUnit.
  ///
  /// In ru, this message translates to:
  /// **'Температура'**
  String get temperatureUnit;

  /// No description provided for @notificationsTitle.
  ///
  /// In ru, this message translates to:
  /// **'УВЕДОМЛЕНИЯ'**
  String get notificationsTitle;

  /// No description provided for @dailyAdvice.
  ///
  /// In ru, this message translates to:
  /// **'Ежедневный совет'**
  String get dailyAdvice;

  /// No description provided for @notificationTime.
  ///
  /// In ru, this message translates to:
  /// **'Время уведомления'**
  String get notificationTime;

  /// No description provided for @aboutTitle.
  ///
  /// In ru, this message translates to:
  /// **'О ПРИЛОЖЕНИИ'**
  String get aboutTitle;

  /// No description provided for @appLabel.
  ///
  /// In ru, this message translates to:
  /// **'Приложение'**
  String get appLabel;

  /// No description provided for @versionLabel.
  ///
  /// In ru, this message translates to:
  /// **'Версия'**
  String get versionLabel;

  /// No description provided for @weatherServerLabel.
  ///
  /// In ru, this message translates to:
  /// **'Метеосервер'**
  String get weatherServerLabel;

  /// No description provided for @cartographyLabel.
  ///
  /// In ru, this message translates to:
  /// **'Картография'**
  String get cartographyLabel;

  /// No description provided for @systemServices.
  ///
  /// In ru, this message translates to:
  /// **'СИСТЕМНЫЕ СЕРВИСЫ'**
  String get systemServices;

  /// No description provided for @gpsStatus.
  ///
  /// In ru, this message translates to:
  /// **'Статус GPS модуля'**
  String get gpsStatus;

  /// No description provided for @gpsActive.
  ///
  /// In ru, this message translates to:
  /// **'Активен'**
  String get gpsActive;

  /// No description provided for @gpsDisabled.
  ///
  /// In ru, this message translates to:
  /// **'Отключен'**
  String get gpsDisabled;

  /// No description provided for @deviceModel.
  ///
  /// In ru, this message translates to:
  /// **'Устройство'**
  String get deviceModel;

  /// No description provided for @vibrationTest.
  ///
  /// In ru, this message translates to:
  /// **'Тест виброотклика'**
  String get vibrationTest;

  /// No description provided for @checkButton.
  ///
  /// In ru, this message translates to:
  /// **'Проверить'**
  String get checkButton;

  /// No description provided for @crashlyticsTestButton.
  ///
  /// In ru, this message translates to:
  /// **'Тест отчёта Crashlytics'**
  String get crashlyticsTestButton;

  /// No description provided for @crashlyticsTestSent.
  ///
  /// In ru, this message translates to:
  /// **'Отчёт об ошибке отправлен в Firebase Crashlytics'**
  String get crashlyticsTestSent;

  /// No description provided for @emptyCities.
  ///
  /// In ru, this message translates to:
  /// **'Список городов пуст'**
  String get emptyCities;

  /// No description provided for @addCity.
  ///
  /// In ru, this message translates to:
  /// **'Добавить город'**
  String get addCity;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get add;

  /// No description provided for @loadWeather.
  ///
  /// In ru, this message translates to:
  /// **'Загрузить погоду'**
  String get loadWeather;

  /// No description provided for @selectedPoint.
  ///
  /// In ru, this message translates to:
  /// **'Выбранная точка'**
  String get selectedPoint;

  /// No description provided for @detailedForecast.
  ///
  /// In ru, this message translates to:
  /// **'Подробный прогноз'**
  String get detailedForecast;

  /// No description provided for @chooseCity.
  ///
  /// In ru, this message translates to:
  /// **'Выберите город на главном экране'**
  String get chooseCity;

  /// No description provided for @outfitRecommendations.
  ///
  /// In ru, this message translates to:
  /// **'Рекомендации по одежде'**
  String get outfitRecommendations;

  /// No description provided for @citiesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Избранные города'**
  String get citiesTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Войдите, чтобы синхронизировать города и настройки'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In ru, this message translates to:
  /// **'EMAIL'**
  String get emailLabel;

  /// No description provided for @emailRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите email'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In ru, this message translates to:
  /// **'Введите корректный email'**
  String get emailInvalid;

  /// No description provided for @passwordLabel.
  ///
  /// In ru, this message translates to:
  /// **'ПАРОЛЬ'**
  String get passwordLabel;

  /// No description provided for @passwordRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите пароль'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In ru, this message translates to:
  /// **'Пароль должен быть не менее 6 символов'**
  String get passwordMinLength;

  /// No description provided for @loginButton.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get loginButton;

  /// No description provided for @orDivider.
  ///
  /// In ru, this message translates to:
  /// **'или'**
  String get orDivider;

  /// No description provided for @signInWithGoogle.
  ///
  /// In ru, this message translates to:
  /// **'Войти с Google'**
  String get signInWithGoogle;

  /// No description provided for @noAccount.
  ///
  /// In ru, this message translates to:
  /// **'Нет аккаунта?'**
  String get noAccount;

  /// No description provided for @registerButton.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрироваться'**
  String get registerButton;

  /// No description provided for @createAccount.
  ///
  /// In ru, this message translates to:
  /// **'Создать аккаунт'**
  String get createAccount;

  /// No description provided for @registerSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Заполните данные для создания профиля в Firebase'**
  String get registerSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In ru, this message translates to:
  /// **'ИМЯ'**
  String get nameLabel;

  /// No description provided for @nameHint.
  ///
  /// In ru, this message translates to:
  /// **'Иван Иванов'**
  String get nameHint;

  /// No description provided for @nameRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите имя'**
  String get nameRequired;

  /// No description provided for @passwordMinHint.
  ///
  /// In ru, this message translates to:
  /// **'Минимум 6 символов'**
  String get passwordMinHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In ru, this message translates to:
  /// **'ПОДТВЕРЖДЕНИЕ ПАРОЛЯ'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In ru, this message translates to:
  /// **'Повторите пароль'**
  String get confirmPasswordHint;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите пароль'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get passwordsDoNotMatch;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт?'**
  String get alreadyHaveAccount;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
