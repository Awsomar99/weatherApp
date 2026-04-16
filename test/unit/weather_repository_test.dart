import 'package:flutter_test/flutter_test.dart';
import 'package:forecast/features/weather/data/datasources/weather_local_data_source.dart';
import 'package:forecast/features/weather/data/datasources/weather_remote_data_source.dart';
import 'package:forecast/features/weather/data/models/location_model.dart';
import 'package:forecast/features/weather/data/models/weather_model.dart';
import 'package:forecast/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class MockWeatherRemoteDataSource extends Mock
    implements WeatherRemoteDataSource {}

class MockWeatherLocalDataSource extends Mock
    implements WeatherLocalDataSource {}

void main() {
  late WeatherRepositoryImpl repository;
  late MockWeatherRemoteDataSource mockRemote;
  late MockWeatherLocalDataSource mockLocal;

  const location = LocationModel(
    name: 'Test City',
    country: 'Test Country',
    latitude: 29.3759,
    longitude: 47.9774,
    isSelected: true,
  );

  final weather = WeatherModel(
    location: location,
    currentTemperature: 32,
    currentHumidity: 50,
    currentWeatherCode: 1,
    currentWindSpeed: 12,
    lastUpdated: DateTime.now(),
    hourlyForecast: const [],
    dailyForecast: const [],
    isFromCache: true,
  );

  setUp(() {
    mockRemote = MockWeatherRemoteDataSource();
    mockLocal = MockWeatherLocalDataSource();

    repository = WeatherRepositoryImpl(
      remoteDataSource: mockRemote,
      localDataSource: mockLocal,
    );
  });

  test('returns cached weather when cache exists and is fresh', () async {
    when(
      () => mockLocal.getCachedWeather(
        latitude: 29.3759,
        longitude: 47.9774,
      ),
    ).thenAnswer((_) async => weather);

    final result = await repository.getBestAvailableWeather(
      latitude: 29.3759,
      longitude: 47.9774,
      locationName: 'Test City',
      country: 'Test Country',
    );

    expect(result, isNotNull);
    expect(result!.location.name, 'Test City');
    expect(result.isFromCache, true);

    verify(
      () => mockLocal.getCachedWeather(
        latitude: 29.3759,
        longitude: 47.9774,
      ),
    ).called(1);

    verifyNever(
      () => mockRemote.getWeather(
        latitude: any(named: 'latitude'),
        longitude: any(named: 'longitude'),
        locationName: any(named: 'locationName'),
        country: any(named: 'country'),
        admin1: any(named: 'admin1'),
        timezone: any(named: 'timezone'),
      ),
    );
  });
}