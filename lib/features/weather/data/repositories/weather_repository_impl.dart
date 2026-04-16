import '../../../../core/utils/cache_policy.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_local_data_source.dart';
import '../datasources/weather_remote_data_source.dart';
import '../models/location_model.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final WeatherLocalDataSource localDataSource;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<LocationEntity>> searchLocations(String query) async {
    return await remoteDataSource.searchLocations(query);
  }

  @override
  Future<WeatherEntity> getWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) async {
    final remoteWeather = await remoteDataSource.getWeather(
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      country: country,
      admin1: admin1,
      timezone: timezone,
    );

    await localDataSource.cacheWeather(remoteWeather);
    return remoteWeather;
  }

  @override
  Future<WeatherEntity?> getCachedWeather({
    required double latitude,
    required double longitude,
  }) async {
    return await localDataSource.getCachedWeather(
      latitude: latitude,
      longitude: longitude,
    );
  }

  @override
  Future<WeatherEntity?> getBestAvailableWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) async {
    final cachedWeather = await localDataSource.getCachedWeather(
      latitude: latitude,
      longitude: longitude,
    );

    if (cachedWeather != null) {
      final cacheStatus = CachePolicy.getStatus(cachedWeather.lastUpdated);

      if (cacheStatus == CacheStatus.fresh) {
        return cachedWeather;
      }

      try {
        final freshWeather = await remoteDataSource.getWeather(
          latitude: latitude,
          longitude: longitude,
          locationName: locationName,
          country: country,
          admin1: admin1,
          timezone: timezone,
        );

        await localDataSource.cacheWeather(freshWeather);
        return freshWeather;
      } catch (_) {
        return cachedWeather;
      }
    }

    try {
      final freshWeather = await remoteDataSource.getWeather(
        latitude: latitude,
        longitude: longitude,
        locationName: locationName,
        country: country,
        admin1: admin1,
        timezone: timezone,
      );

      await localDataSource.cacheWeather(freshWeather);
      return freshWeather;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> refreshWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) async {
    final remoteWeather = await remoteDataSource.getWeather(
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      country: country,
      admin1: admin1,
      timezone: timezone,
    );

    await localDataSource.cacheWeather(remoteWeather);
  }

  @override
  Future<void> saveSelectedLocation(LocationEntity location) async {
    await localDataSource.saveSelectedLocation(
      LocationModel.fromEntity(location),
    );
  }

  @override
  Future<LocationEntity?> getSavedLocation() async {
    return await localDataSource.getSavedLocation();
  }
}