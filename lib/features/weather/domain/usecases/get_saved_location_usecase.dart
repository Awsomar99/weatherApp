import '../entities/location_entity.dart';
import '../repositories/weather_repository.dart';

class GetSavedLocationUseCase {
  final WeatherRepository repository;

  GetSavedLocationUseCase(this.repository);

  Future<LocationEntity?> call() {
    return repository.getSavedLocation();
  }
}