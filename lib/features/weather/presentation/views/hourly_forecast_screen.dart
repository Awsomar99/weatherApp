import 'package:flutter/material.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_date_formatter.dart';
import '../../../../core/utils/temperature_converter.dart';
import '../../../../core/utils/weather_code_mapper.dart';
import '../../../../core/widgets/app_empty_widget.dart';
import '../viewmodels/weather_viewmodel.dart';

class HourlyForecastScreen extends StatelessWidget {
  const HourlyForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weather = context.watch<WeatherViewModel>().weather;
    final settingsViewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hourly Forecast'),
        centerTitle: true,
      ),
      body: weather == null || weather.hourlyForecast.isEmpty
          ? const AppEmptyWidget(
              icon: Icons.schedule,
              title: 'No hourly forecast available',
              subtitle: 'Try refreshing or selecting another location',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: weather.hourlyForecast.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = weather.hourlyForecast[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    leading: Icon(
                      WeatherCodeMapper.getIcon(item.weatherCode),
                      size: 30,
                    ),
                    title: Text(AppDateFormatter.formatHour(item.time)),
                    subtitle: Text(
                      WeatherCodeMapper.getDescription(item.weatherCode),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          TemperatureConverter.format(
                            item.temperature,
                            unit: settingsViewModel.temperatureUnit,
                          ),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${item.windSpeed.toStringAsFixed(1)} km/h',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}