import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetWeatherUseCase {
  final WeatherRepository repository;

  GetWeatherUseCase(this.repository);

  Future<WeatherEntity> call({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) {
    return repository.getWeather(
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      country: country,
      admin1: admin1,
      timezone: timezone,
    );
  }
}