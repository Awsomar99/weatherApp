import '../entities/location_entity.dart';
import '../entities/weather_entity.dart';

abstract class WeatherRepository {
  Future<List<LocationEntity>> searchLocations(String query);

  Future<WeatherEntity> getWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  });

  Future<WeatherEntity?> getCachedWeather({
    required double latitude,
    required double longitude,
  });

  Future<WeatherEntity?> getBestAvailableWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  });

  Future<void> refreshWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  });

  Future<void> saveSelectedLocation(LocationEntity location);

  Future<LocationEntity?> getSavedLocation();
}