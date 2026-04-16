import '../entities/location_entity.dart';
import '../repositories/weather_repository.dart';

class SearchLocationsUseCase {
  final WeatherRepository repository;

  SearchLocationsUseCase(this.repository);

  Future<List<LocationEntity>> call(String query) {
    return repository.searchLocations(query);
  }
}