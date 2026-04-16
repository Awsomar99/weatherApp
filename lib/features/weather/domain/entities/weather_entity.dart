import 'daily_forecast_entity.dart';
import 'hourly_forecast_entity.dart';
import 'location_entity.dart';

class WeatherEntity {
  final LocationEntity location;
  final double currentTemperature;
  final int currentHumidity;
  final int currentWeatherCode;
  final double currentWindSpeed;
  final DateTime lastUpdated;
  final List<HourlyForecastEntity> hourlyForecast;
  final List<DailyForecastEntity> dailyForecast;
  final bool isFromCache;

  const WeatherEntity({
    required this.location,
    required this.currentTemperature,
    required this.currentHumidity,
    required this.currentWeatherCode,
    required this.currentWindSpeed,
    required this.lastUpdated,
    required this.hourlyForecast,
    required this.dailyForecast,
    this.isFromCache = false,
  });

  WeatherEntity copyWith({
    LocationEntity? location,
    double? currentTemperature,
    int? currentHumidity,
    int? currentWeatherCode,
    double? currentWindSpeed,
    DateTime? lastUpdated,
    List<HourlyForecastEntity>? hourlyForecast,
    List<DailyForecastEntity>? dailyForecast,
    bool? isFromCache,
  }) {
    return WeatherEntity(
      location: location ?? this.location,
      currentTemperature: currentTemperature ?? this.currentTemperature,
      currentHumidity: currentHumidity ?? this.currentHumidity,
      currentWeatherCode: currentWeatherCode ?? this.currentWeatherCode,
      currentWindSpeed: currentWindSpeed ?? this.currentWindSpeed,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      hourlyForecast: hourlyForecast ?? this.hourlyForecast,
      dailyForecast: dailyForecast ?? this.dailyForecast,
      isFromCache: isFromCache ?? this.isFromCache,
    );
  }
}