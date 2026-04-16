import '../repositories/weather_repository.dart';

class RefreshWeatherUseCase {
  final WeatherRepository repository;

  RefreshWeatherUseCase(this.repository);

  Future<void> call({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) {
    return repository.refreshWeather(
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      country: country,
      admin1: admin1,
      timezone: timezone,
    );
  }
}