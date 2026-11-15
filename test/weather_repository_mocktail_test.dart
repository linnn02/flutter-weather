import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weather_outfit_advisor/data/repositories/weather_repository.dart';
import 'package:weather_outfit_advisor/data/services/local_storage_service.dart';
import 'package:weather_outfit_advisor/data/services/weather_api_service.dart';
import 'package:weather_outfit_advisor/domain/models/weather_model.dart';

class MockWeatherApiService extends Mock implements WeatherApiService {}

class MockLocalStorageService extends Mock implements LocalStorageService {}

void main() {
  test('WeatherRepository returns valid cached weather with mocktail',
      () async {
    final api = MockWeatherApiService();
    final storage = MockLocalStorageService();
    final cached = WeatherModel(
      cityName: 'Алматы',
      countryCode: 'KZ',
      latitude: 43.25,
      longitude: 76.94,
      temperature: 22,
      feelsLike: 21,
      tempMin: 18,
      tempMax: 25,
      humidity: 55,
      windSpeed: 4,
      windDegree: 90,
      visibility: 10000,
      pressure: 1013,
      clouds: 10,
      weatherMain: 'Clear',
      weatherDescription: 'ясно',
      weatherIcon: '01d',
      sunrise: 1000000,
      sunset: 9999999999,
      timestamp: DateTime.now(),
    );

    when(() => storage.isCacheValid('Алматы')).thenReturn(true);
    when(() => storage.getCachedWeather('Алматы')).thenReturn(cached.toJson());

    final result = await WeatherRepository(
      apiService: api,
      localStorageService: storage,
    ).getCurrentWeather('Алматы');

    expect(result.cityName, 'Алматы');
    verifyNever(() => api.fetchWeatherByCity(any()));
  });
}
