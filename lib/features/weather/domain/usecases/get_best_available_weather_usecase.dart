import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetBestAvailableWeatherUseCase {
  final WeatherRepository repository;

  GetBestAvailableWeatherUseCase(this.repository);

  Future<WeatherEntity?> call({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) {
    return repository.getBestAvailableWeather(
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      country: country,
      admin1: admin1,
      timezone: timezone,
    );
  }
}