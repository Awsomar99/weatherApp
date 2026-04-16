import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/location_model.dart';
import '../models/weather_model.dart';

abstract class WeatherLocalDataSource {
  Future<void> cacheWeather(WeatherModel weather);

  Future<WeatherModel?> getCachedWeather({
    required double latitude,
    required double longitude,
  });

  Future<void> saveSelectedLocation(LocationModel location);

  Future<LocationModel?> getSavedLocation();
}

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  final SharedPreferences prefs;

  WeatherLocalDataSourceImpl({required this.prefs});

  static const String _selectedLocationKey = 'selected_location';

  String _weatherCacheKey(double latitude, double longitude) {
    return 'weather_cache_${latitude.toStringAsFixed(4)}_${longitude.toStringAsFixed(4)}';
  }

  @override
  Future<void> cacheWeather(WeatherModel weather) async {
    final key = _weatherCacheKey(
      weather.location.latitude,
      weather.location.longitude,
    );

    final jsonString = jsonEncode(weather.toCacheJson());
    await prefs.setString(key, jsonString);
  }

  @override
  Future<WeatherModel?> getCachedWeather({
    required double latitude,
    required double longitude,
  }) async {
    final key = _weatherCacheKey(latitude, longitude);
    final jsonString = prefs.getString(key);

    if (jsonString == null || jsonString.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    return WeatherModel.fromCacheJson(decoded);
  }

  @override
  Future<void> saveSelectedLocation(LocationModel location) async {
    final updatedLocation = LocationModel(
      name: location.name,
      country: location.country,
      latitude: location.latitude,
      longitude: location.longitude,
      admin1: location.admin1,
      timezone: location.timezone,
      isSelected: true,
    );

    final jsonString = jsonEncode(updatedLocation.toCacheJson());
    await prefs.setString(_selectedLocationKey, jsonString);
  }

  @override
  Future<LocationModel?> getSavedLocation() async {
    final jsonString = prefs.getString(_selectedLocationKey);

    if (jsonString == null || jsonString.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    return LocationModel.fromCacheJson(decoded);
  }
}