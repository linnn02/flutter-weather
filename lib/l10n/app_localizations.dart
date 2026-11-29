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

  /// No description provided for @themeTitle.
  ///
  /// In ru, this message translates to:
  /// **'ОФОРМЛЕНИЕ'**
  String get themeTitle;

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
