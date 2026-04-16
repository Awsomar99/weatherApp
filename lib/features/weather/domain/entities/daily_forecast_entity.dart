class DailyForecastEntity {
  final DateTime date;
  final double minTemperature;
  final double maxTemperature;
  final int weatherCode;

  const DailyForecastEntity({
    required this.date,
    required this.minTemperature,
    required this.maxTemperature,
    required this.weatherCode,
  });
}