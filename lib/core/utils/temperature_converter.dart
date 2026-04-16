class TemperatureConverter {
  static double toFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  static String format(
    double celsius, {
    required String unit,
    int fractionDigits = 1,
  }) {
    final value = unit == 'F' ? toFahrenheit(celsius) : celsius;
    return '${value.toStringAsFixed(fractionDigits)}°$unit';
  }
}