// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Weather & Outfit Advisor';

  @override
  String get tabWeather => 'Ауа райы';

  @override
  String get tabForecast => 'Болжам';

  @override
  String get tabOutfit => 'Киім';

  @override
  String get tabMap => 'Карта';

  @override
  String get tabCities => 'Қалалар';

  @override
  String get tabSettings => 'Баптаулар';

  @override
  String get searchHint => 'Қаланы іздеу...';

  @override
  String get refreshWeather => 'Ауа райын жаңарту';

  @override
  String get offlineMode => 'Офлайн режимі (сақталған деректер көрсетілген)';

  @override
  String get offlineModeBanner => 'Офлайн режимі — сақталған деректер';

  @override
  String get errorLoadingWeather => 'Ауа райын жүктеу қатесі';

  @override
  String get retry => 'Қайталау';

  @override
  String todayConditionSummary(String desc, String temp) {
    return 'Бүгін $desc күтіледі, температура $temp дейін.';
  }

  @override
  String get currentLocation => 'Ағымдағы орын';

  @override
  String tempMaxShort(String temp) {
    return 'Макс.: $temp';
  }

  @override
  String tempMinShort(String temp) {
    return 'Мин.: $temp';
  }

  @override
  String get windLabel => 'ЖЕЛ';

  @override
  String windUnit(String speed) {
    return '$speed м/с';
  }

  @override
  String windGusts(String speed) {
    return 'Екпіні $speed м/с дейін';
  }

  @override
  String get humidityLabel => 'ЫЛҒАЛДЫЛЫҚ';

  @override
  String dewPoint(String temp) {
    return 'Шық нүктесі қазір $temp°';
  }

  @override
  String get visibilityLabel => 'КӨРІНУ';

  @override
  String visibilityUnit(String distance) {
    return '$distance км';
  }

  @override
  String get visibilityIdeal => 'Тамаша көріну';

  @override
  String get visibilityModerate => 'Орташа көріну';

  @override
  String get pressureLabel => 'ҚЫСЫМ';

  @override
  String pressureUnit(String pressure) {
    return '$pressure гПа';
  }

  @override
  String get pressureNormal => 'Қалыпты қысым';

  @override
  String get nowLabel => 'Қазір';

  @override
  String get stableWeatherSummary => 'Күн бойы тұрақты ауа райы күтіледі.';

  @override
  String get fiveDayForecast => '5 КҮНДІК БОЛЖАМ';

  @override
  String get todayLabel => 'Бүгін';

  @override
  String get hourlyChartSummary =>
      '24 сағаттық температура және жауын-шашын ықтималдығы графигі.';

  @override
  String get outfitCardTitle => 'КИІМ БОЙЫНША ҰСЫНЫС';

  @override
  String get moreDetails => 'Толығырақ';

  @override
  String moreItemsHint(int count) {
    return 'Тағы +$count зат — толық тізім үшін басыңыз';
  }

  @override
  String get loadWeatherFirst => 'Басты экранда ауа райын жүктеңіз';

  @override
  String get whatToWearToday => 'Бүгін не кию керек?';

  @override
  String get tipsOfTheDay => 'КҮН КЕҢЕСТЕРІ';

  @override
  String get outfitCatHot => '🔥 ЫСТЫҚ АУА РАЙЫ';

  @override
  String get outfitCatWarm => '☀️ ЖЫЛЫ АУА РАЙЫ';

  @override
  String get outfitCatMild => '🌤️ ЖАЙЛЫ';

  @override
  String get outfitCatCool => '🌬️ САЛҚЫН';

  @override
  String get outfitCatCold => '❄️ АЯЗДЫ';

  @override
  String get outfitCatVeryCold => '🥶 ҚАТТЫ АЯЗ';

  @override
  String get outfitCatRainy => '🌧️ ЖАҢБЫРЛЫ';

  @override
  String get outfitCatSnowy => '🌨️ ҚАР ЖАУУЫ';

  @override
  String get outfitCatStormy => '⛈️ ДАУЫЛ / НАЙЗАҒАЙ';

  @override
  String get returnToCurrentCity => 'Ағымдағы қалаға оралу';

  @override
  String coordinatesText(String lat, String lon) {
    return 'Ендік: $lat, Бойлық: $lon';
  }

  @override
  String get weatherShort => 'Ауа райы';

  @override
  String get currentCityLegend => 'Ағымдағы қала';

  @override
  String get favoritesLegend => 'Таңдаулылар';

  @override
  String cityRemoved(String city) {
    return '$city тізімнен өшірілді';
  }

  @override
  String get loading => 'Жүктелуде...';

  @override
  String maxMinTemp(String max, String min) {
    return 'Макс.: $max, Мин.: $min';
  }

  @override
  String get cityNameHint => 'Қала атауы...';

  @override
  String get language => 'Интерфейс тілі';

  @override
  String get russian => 'Русский';

  @override
  String get kazakh => 'Қазақша';

  @override
  String get english => 'English';

  @override
  String get settingsTitle => 'Баптаулар';

  @override
  String get profileAndSync => 'ПРОФИЛЬ ЖӘНЕ СИНХРОНДАУ';

  @override
  String get userDefaultName => 'Пайдаланушы';

  @override
  String get guestMode => 'Қонақ режимі';

  @override
  String get logout => 'Шығу';

  @override
  String get logoutTitle => 'Аккаунттан шығу';

  @override
  String get logoutConfirm =>
      'Шыққыңыз келетініне сенімдісіз бе? Жергілікті деректер сақталады.';

  @override
  String get themeTitle => 'ДИЗАЙН ТАҚЫРЫБЫ';

  @override
  String get appTheme => 'Қосымша тақырыбы';

  @override
  String get themeLight => 'Ашық';

  @override
  String get themeAuto => 'Авто';

  @override
  String get themeDark => 'Күңгірт';

  @override
  String get unitsTitle => 'ӨЛШЕМ БІРЛІКТЕРІ';

  @override
  String get temperatureUnit => 'Температура';

  @override
  String get notificationsTitle => 'ХАБАРЛАМАЛАР';

  @override
  String get dailyAdvice => 'Күнделікті кеңес';

  @override
  String get notificationTime => 'Хабарлама уақыты';

  @override
  String get aboutTitle => 'ҚОСЫМША ТУРАЛЫ';

  @override
  String get appLabel => 'Қосымша';

  @override
  String get versionLabel => 'Нұсқа';

  @override
  String get weatherServerLabel => 'Метеосервер';

  @override
  String get cartographyLabel => 'Картография';

  @override
  String get systemServices => 'ЖҮЙЕЛІК ҚЫЗМЕТТЕР';

  @override
  String get gpsStatus => 'GPS модулінің күйі';

  @override
  String get gpsActive => 'Қосулы';

  @override
  String get gpsDisabled => 'Өшірулі';

  @override
  String get deviceModel => 'Құрылғы';

  @override
  String get vibrationTest => 'Дірілді тексеру';

  @override
  String get checkButton => 'Тексеру';

  @override
  String get crashlyticsTestButton => 'Crashlytics есебін тексеру';

  @override
  String get crashlyticsTestSent =>
      'Қате туралы есеп Firebase Crashlytics-ке жіберілді';

  @override
  String get emptyCities => 'Қалалар тізімі бос';

  @override
  String get addCity => 'Қала қосу';

  @override
  String get cancel => 'Бас тарту';

  @override
  String get add => 'Қосу';

  @override
  String get loadWeather => 'Ауа райын жүктеу';

  @override
  String get selectedPoint => 'Таңдалған нүкте';

  @override
  String get detailedForecast => 'Толық болжам';

  @override
  String get chooseCity => 'Басты экраннан қаланы таңдаңыз';

  @override
  String get outfitRecommendations => 'Киім бойынша ұсыныстар';

  @override
  String get citiesTitle => 'Таңдаулы қалалар';

  @override
  String get loginSubtitle => 'Қалалар мен баптауларды синхрондау үшін кіріңіз';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get emailRequired => 'Email енгізіңіз';

  @override
  String get emailInvalid => 'Дұрыс email енгізіңіз';

  @override
  String get passwordLabel => 'ҚҰПИЯ СӨЗ';

  @override
  String get passwordRequired => 'Құпия сөзді енгізіңіз';

  @override
  String get passwordMinLength => 'Құпия сөз кемінде 6 таңбадан тұруы тиіс';

  @override
  String get loginButton => 'Кіру';

  @override
  String get orDivider => 'немесе';

  @override
  String get signInWithGoogle => 'Google арқылы кіру';

  @override
  String get noAccount => 'Аккаунт жоқ па?';

  @override
  String get registerButton => 'Тіркелу';

  @override
  String get createAccount => 'Аккаунт құру';

  @override
  String get registerSubtitle =>
      'Firebase профилін құру үшін деректерді толтырыңыз';

  @override
  String get nameLabel => 'АТЫ';

  @override
  String get nameHint => 'Асан Үсенов';

  @override
  String get nameRequired => 'Атыңызды енгізіңіз';

  @override
  String get passwordMinHint => 'Кемінде 6 таңба';

  @override
  String get confirmPasswordLabel => 'ҚҰПИЯ СӨЗДІ РАСТАУ';

  @override
  String get confirmPasswordHint => 'Құпия сөзді қайталаңыз';

  @override
  String get confirmPasswordRequired => 'Құпия сөзді растаңыз';

  @override
  String get passwordsDoNotMatch => 'Құпия сөздер сәйкес келмейді';

  @override
  String get alreadyHaveAccount => 'Аккаунтыңыз бар ма?';
}
