import '../entities/location_entity.dart';
import '../repositories/weather_repository.dart';

class SaveLocationUseCase {
  final WeatherRepository repository;

  SaveLocationUseCase(this.repository);

  Future<void> call(LocationEntity location) {
    return repository.saveSelectedLocation(location);
  }
}