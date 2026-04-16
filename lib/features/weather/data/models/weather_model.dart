import '../../domain/entities/weather_entity.dart';
import 'daily_forecast_model.dart';
import 'hourly_forecast_model.dart';
import 'location_model.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.location,
    required super.currentTemperature,
    required super.currentHumidity,
    required super.currentWeatherCode,
    required super.currentWindSpeed,
    required super.lastUpdated,
    required super.hourlyForecast,
    required super.dailyForecast,
    super.isFromCache,
  });

  factory WeatherModel.fromApiJson({
    required Map<String, dynamic> json,
    required LocationModel location,
  }) {
    final current = json['current'] as Map<String, dynamic>? ?? {};
    final hourly = json['hourly'] as Map<String, dynamic>? ?? {};
    final daily = json['daily'] as Map<String, dynamic>? ?? {};

    final List<dynamic> hourlyTimes = hourly['time'] ?? [];
    final List<dynamic> hourlyTemps = hourly['temperature_2m'] ?? [];
    final List<dynamic> hourlyHumidity = hourly['relative_humidity_2m'] ?? [];
    final List<dynamic> hourlyCodes = hourly['weather_code'] ?? [];
    final List<dynamic> hourlyWind = hourly['wind_speed_10m'] ?? [];

    final List<dynamic> dailyTimes = daily['time'] ?? [];
    final List<dynamic> dailyMinTemps = daily['temperature_2m_min'] ?? [];
    final List<dynamic> dailyMaxTemps = daily['temperature_2m_max'] ?? [];
    final List<dynamic> dailyCodes = daily['weather_code'] ?? [];

    final hourlyForecast = <HourlyForecastModel>[];
    for (int i = 0; i < hourlyTimes.length; i++) {
      hourlyForecast.add(
        HourlyForecastModel.fromValues(
          time: DateTime.parse(hourlyTimes[i]),
          temperature: (hourlyTemps[i] as num).toDouble(),
          humidity: (hourlyHumidity[i] as num).toInt(),
          weatherCode: (hourlyCodes[i] as num).toInt(),
          windSpeed: (hourlyWind[i] as num).toDouble(),
        ),
      );
    }

    final dailyForecast = <DailyForecastModel>[];
    for (int i = 0; i < dailyTimes.length; i++) {
      dailyForecast.add(
        DailyForecastModel.fromValues(
          date: DateTime.parse(dailyTimes[i]),
          minTemperature: (dailyMinTemps[i] as num).toDouble(),
          maxTemperature: (dailyMaxTemps[i] as num).toDouble(),
          weatherCode: (dailyCodes[i] as num).toInt(),
        ),
      );
    }

    return WeatherModel(
      location: location,
      currentTemperature:
          (current['temperature_2m'] as num?)?.toDouble() ?? 0.0,
      currentHumidity:
          (current['relative_humidity_2m'] as num?)?.toInt() ?? 0,
      currentWeatherCode:
          (current['weather_code'] as num?)?.toInt() ?? 0,
      currentWindSpeed:
          (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0,
      lastUpdated: DateTime.now(),
      hourlyForecast: hourlyForecast,
      dailyForecast: dailyForecast,
      isFromCache: false,
    );
  }

  factory WeatherModel.fromCacheJson(Map<String, dynamic> json) {
    return WeatherModel(
      location: LocationModel.fromCacheJson(
        Map<String, dynamic>.from(json['location']),
      ),
      currentTemperature:
          (json['currentTemperature'] as num).toDouble(),
      currentHumidity: (json['currentHumidity'] as num).toInt(),
      currentWeatherCode: (json['currentWeatherCode'] as num).toInt(),
      currentWindSpeed: (json['currentWindSpeed'] as num).toDouble(),
      lastUpdated: DateTime.parse(json['lastUpdated']),
      hourlyForecast: (json['hourlyForecast'] as List<dynamic>)
          .map(
            (e) => HourlyForecastModel.fromCacheJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),
      dailyForecast: (json['dailyForecast'] as List<dynamic>)
          .map(
            (e) => DailyForecastModel.fromCacheJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),
      isFromCache: true,
    );
  }

  Map<String, dynamic> toCacheJson() {
    return {
      'location': (location as LocationModel).toCacheJson(),
      'currentTemperature': currentTemperature,
      'currentHumidity': currentHumidity,
      'currentWeatherCode': currentWeatherCode,
      'currentWindSpeed': currentWindSpeed,
      'lastUpdated': lastUpdated.toIso8601String(),
      'hourlyForecast': hourlyForecast
          .map((e) => (e as HourlyForecastModel).toCacheJson())
          .toList(),
      'dailyForecast': dailyForecast
          .map((e) => (e as DailyForecastModel).toCacheJson())
          .toList(),
    };
  }
}