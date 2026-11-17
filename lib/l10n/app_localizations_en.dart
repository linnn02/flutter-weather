// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather & Outfit Advisor';

  @override
  String get tabWeather => 'Weather';

  @override
  String get tabForecast => 'Forecast';

  @override
  String get tabOutfit => 'Outfit';

  @override
  String get tabMap => 'Map';

  @override
  String get tabCities => 'Cities';

  @override
  String get tabSettings => 'Options';

  @override
  String get searchHint => 'Search city...';

  @override
  String get refreshWeather => 'Refresh weather';

  @override
  String get offlineMode => 'Offline mode (cached data shown)';

  @override
  String get offlineModeBanner => 'Offline mode — cached data';

  @override
  String get errorLoadingWeather => 'Failed to load weather';

  @override
  String get retry => 'Retry';

  @override
  String todayConditionSummary(String desc, String temp) {
    return 'Today expects $desc, temperatures up to $temp.';
  }

  @override
  String get currentLocation => 'Current location';

  @override
  String tempMaxShort(String temp) {
    return 'H: $temp';
  }

  @override
  String tempMinShort(String temp) {
    return 'L: $temp';
  }

  @override
  String get windLabel => 'WIND';

  @override
  String windUnit(String speed) {
    return '$speed m/s';
  }

  @override
  String windGusts(String speed) {
    return 'Gusts up to $speed m/s';
  }

  @override
  String get humidityLabel => 'HUMIDITY';

  @override
  String dewPoint(String temp) {
    return 'Dew point is $temp° now';
  }

  @override
  String get visibilityLabel => 'VISIBILITY';

  @override
  String visibilityUnit(String distance) {
    return '$distance km';
  }

  @override
  String get visibilityIdeal => 'Perfect visibility';

  @override
  String get visibilityModerate => 'Moderate visibility';

  @override
  String get pressureLabel => 'PRESSURE';

  @override
  String pressureUnit(String pressure) {
    return '$pressure hPa';
  }

  @override
  String get pressureNormal => 'Normal pressure';

  @override
  String get nowLabel => 'Now';

  @override
  String get stableWeatherSummary =>
      'Stable weather is expected throughout the day.';

  @override
  String get fiveDayForecast => '5-DAY FORECAST';

  @override
  String get todayLabel => 'Today';

  @override
  String get hourlyChartSummary =>
      'Hourly temperature and precipitation probability for 24 hours.';

  @override
  String get outfitCardTitle => 'OUTFIT RECOMMENDATION';

  @override
  String get moreDetails => 'Details';

  @override
  String moreItemsHint(int count) {
    return '+$count more items — tap for full list';
  }

  @override
  String get loadWeatherFirst => 'Load weather on the home screen';

  @override
  String get whatToWearToday => 'What to wear today?';

  @override
  String get tipsOfTheDay => 'TIPS OF THE DAY';

  @override
  String get outfitCatHot => '🔥 HOT WEATHER';

  @override
  String get outfitCatWarm => '☀️ WARM WEATHER';

  @override
  String get outfitCatMild => '🌤️ MILD & COMFY';

  @override
  String get outfitCatCool => '🌬️ COOL WEATHER';

  @override
  String get outfitCatCold => '❄️ FREEZING';

  @override
  String get outfitCatVeryCold => '🥶 EXTREME COLD';

  @override
  String get outfitCatRainy => '🌧️ RAINY';

  @override
  String get outfitCatSnowy => '🌨️ SNOWY';

  @override
  String get outfitCatStormy => '⛈️ STORM / THUNDER';

  @override
  String get returnToCurrentCity => 'Return to current city';

  @override
  String coordinatesText(String lat, String lon) {
    return 'Latitude: $lat, Longitude: $lon';
  }

  @override
  String get weatherShort => 'Weather';

  @override
  String get currentCityLegend => 'Current city';

  @override
  String get favoritesLegend => 'Favorites';

  @override
  String cityRemoved(String city) {
    return '$city removed from list';
  }

  @override
  String get loading => 'Loading...';

  @override
  String maxMinTemp(String max, String min) {
    return 'H: $max, L: $min';
  }

  @override
  String get cityNameHint => 'City name...';

  @override
  String get language => 'Language';

  @override
  String get russian => 'Русский';

  @override
  String get kazakh => 'Қазақша';

  @override
  String get english => 'English';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get profileAndSync => 'PROFILE & SYNC';

  @override
  String get userDefaultName => 'User';

  @override
  String get guestMode => 'Guest mode';

  @override
  String get logout => 'Log out';

  @override
  String get logoutTitle => 'Log out';

  @override
  String get logoutConfirm =>
      'Are you sure you want to log out? Local data will be kept.';

  @override
  String get themeTitle => 'APPEARANCE';

  @override
  String get appTheme => 'App theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeDark => 'Dark';

  @override
  String get unitsTitle => 'UNITS';

  @override
  String get temperatureUnit => 'Temperature';

  @override
  String get notificationsTitle => 'NOTIFICATIONS';

  @override
  String get dailyAdvice => 'Daily outfit tip';

  @override
  String get notificationTime => 'Notification time';

  @override
  String get aboutTitle => 'ABOUT';

  @override
  String get appLabel => 'App';

  @override
  String get versionLabel => 'Version';

  @override
  String get weatherServerLabel => 'Weather API';

  @override
  String get cartographyLabel => 'Maps';

  @override
  String get systemServices => 'SYSTEM SERVICES';

  @override
  String get gpsStatus => 'GPS sensor status';

  @override
  String get gpsActive => 'Active';

  @override
  String get gpsDisabled => 'Disabled';

  @override
  String get deviceModel => 'Device';

  @override
  String get vibrationTest => 'Haptic feedback test';

  @override
  String get checkButton => 'Check';

  @override
  String get crashlyticsTestButton => 'Test Crashlytics report';

  @override
  String get crashlyticsTestSent =>
      'Test error report sent to Firebase Crashlytics';

  @override
  String get emptyCities => 'City list is empty';

  @override
  String get addCity => 'Add city';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get loadWeather => 'Load weather';

  @override
  String get selectedPoint => 'Selected location';

  @override
  String get detailedForecast => 'Detailed forecast';

  @override
  String get chooseCity => 'Choose a city on the home screen';

  @override
  String get outfitRecommendations => 'Outfit recommendations';

  @override
  String get citiesTitle => 'Favorite cities';

  @override
  String get loginSubtitle => 'Sign in to sync your cities and settings';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get emailRequired => 'Enter email';

  @override
  String get emailInvalid => 'Enter a valid email';

  @override
  String get passwordLabel => 'PASSWORD';

  @override
  String get passwordRequired => 'Enter password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get loginButton => 'Sign in';

  @override
  String get orDivider => 'or';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get registerButton => 'Sign up';

  @override
  String get createAccount => 'Create account';

  @override
  String get registerSubtitle =>
      'Fill in your details to create a Firebase profile';

  @override
  String get nameLabel => 'NAME';

  @override
  String get nameHint => 'John Doe';

  @override
  String get nameRequired => 'Enter your name';

  @override
  String get passwordMinHint => 'At least 6 characters';

  @override
  String get confirmPasswordLabel => 'CONFIRM PASSWORD';

  @override
  String get confirmPasswordHint => 'Repeat password';

  @override
  String get confirmPasswordRequired => 'Confirm password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get alreadyHaveAccount => 'Already have an account?';
}
