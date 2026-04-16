import '../../domain/entities/hourly_forecast_entity.dart';

class HourlyForecastModel extends HourlyForecastEntity {
  const HourlyForecastModel({
    required super.time,
    required super.temperature,
    required super.humidity,
    required super.weatherCode,
    required super.windSpeed,
  });

  factory HourlyForecastModel.fromValues({
    required DateTime time,
    required double temperature,
    required int humidity,
    required int weatherCode,
    required double windSpeed,
  }) {
    return HourlyForecastModel(
      time: time,
      temperature: temperature,
      humidity: humidity,
      weatherCode: weatherCode,
      windSpeed: windSpeed,
    );
  }

  factory HourlyForecastModel.fromCacheJson(Map<String, dynamic> json) {
    return HourlyForecastModel(
      time: DateTime.parse(json['time']),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toCacheJson() {
    return {
      'time': time.toIso8601String(),
      'temperature': temperature,
      'humidity': humidity,
      'weatherCode': weatherCode,
      'windSpeed': windSpeed,
    };
  }
}