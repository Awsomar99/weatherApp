class HourlyForecastEntity {
  final DateTime time;
  final double temperature;
  final int humidity;
  final int weatherCode;
  final double windSpeed;

  const HourlyForecastEntity({
    required this.time,
    required this.temperature,
    required this.humidity,
    required this.weatherCode,
    required this.windSpeed,
  });
}