import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetCachedWeatherUseCase {
  final WeatherRepository repository;

  GetCachedWeatherUseCase(this.repository);

  Future<WeatherEntity?> call({
    required double latitude,
    required double longitude,
  }) {
    return repository.getCachedWeather(
      latitude: latitude,
      longitude: longitude,
    );
  }
}