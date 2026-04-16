import '../../domain/entities/daily_forecast_entity.dart';

class DailyForecastModel extends DailyForecastEntity {
  const DailyForecastModel({
    required super.date,
    required super.minTemperature,
    required super.maxTemperature,
    required super.weatherCode,
  });

  factory DailyForecastModel.fromValues({
    required DateTime date,
    required double minTemperature,
    required double maxTemperature,
    required int weatherCode,
  }) {
    return DailyForecastModel(
      date: date,
      minTemperature: minTemperature,
      maxTemperature: maxTemperature,
      weatherCode: weatherCode,
    );
  }

  factory DailyForecastModel.fromCacheJson(Map<String, dynamic> json) {
    return DailyForecastModel(
      date: DateTime.parse(json['date']),
      minTemperature: (json['minTemperature'] as num).toDouble(),
      maxTemperature: (json['maxTemperature'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
    );
  }

  Map<String, dynamic> toCacheJson() {
    return {
      'date': date.toIso8601String(),
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
      'weatherCode': weatherCode,
    };
  }
}