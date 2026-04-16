import 'package:flutter/material.dart';

import '../../domain/entities/location_entity.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/usecases/get_best_available_weather_usecase.dart';
import '../../domain/usecases/refresh_weather_usecase.dart';

class WeatherViewModel extends ChangeNotifier {
  final GetBestAvailableWeatherUseCase getBestAvailableWeatherUseCase;
  final RefreshWeatherUseCase refreshWeatherUseCase;

  WeatherViewModel({
    required this.getBestAvailableWeatherUseCase,
    required this.refreshWeatherUseCase,
  });

  WeatherEntity? _weather;
  bool _isLoading = false;
  bool _isRefreshing = false;
  String? _errorMessage;
  bool _hasLoadedOnce = false;

  WeatherEntity? get weather => _weather;
  bool get isLoading => _isLoading;
  bool get isRefreshing => _isRefreshing;
  String? get errorMessage => _errorMessage;
  bool get hasLoadedOnce => _hasLoadedOnce;
  bool get hasWeather => _weather != null;
  bool get isFromCache => _weather?.isFromCache ?? false;

  Future<void> loadWeather(LocationEntity location) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await getBestAvailableWeatherUseCase(
        latitude: location.latitude,
        longitude: location.longitude,
        locationName: location.name,
        country: location.country,
        admin1: location.admin1,
        timezone: location.timezone,
      );

      if (result == null) {
        _errorMessage = 'No internet connection and no cached weather found.';
      } else {
        _weather = result;
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      _hasLoadedOnce = true;
      notifyListeners();
    }
  }

  Future<void> refreshWeather(LocationEntity location) async {
    _isRefreshing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await refreshWeatherUseCase(
        latitude: location.latitude,
        longitude: location.longitude,
        locationName: location.name,
        country: location.country,
        admin1: location.admin1,
        timezone: location.timezone,
      );

      final result = await getBestAvailableWeatherUseCase(
        latitude: location.latitude,
        longitude: location.longitude,
        locationName: location.name,
        country: location.country,
        admin1: location.admin1,
        timezone: location.timezone,
      );

      if (result != null) {
        _weather = result;
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }

  void clearWeather() {
    _weather = null;
    _errorMessage = null;
    _isLoading = false;
    _isRefreshing = false;
    _hasLoadedOnce = false;
    notifyListeners();
  }
}