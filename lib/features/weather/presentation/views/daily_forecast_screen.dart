import 'package:flutter/material.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_date_formatter.dart';
import '../../../../core/utils/temperature_converter.dart';
import '../../../../core/utils/weather_code_mapper.dart';
import '../../../../core/widgets/app_empty_widget.dart';
import '../viewmodels/weather_viewmodel.dart';

class DailyForecastScreen extends StatelessWidget {
  const DailyForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weather = context.watch<WeatherViewModel>().weather;
    final settingsViewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Forecast'),
        centerTitle: true,
      ),
      body: weather == null || weather.dailyForecast.isEmpty
          ? const AppEmptyWidget(
              icon: Icons.calendar_today_outlined,
              title: 'No daily forecast available',
              subtitle: 'Try refreshing or selecting another location',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: weather.dailyForecast.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = weather.dailyForecast[index];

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
                    title: Text(AppDateFormatter.formatDay(item.date)),
                    subtitle: Text(
                      '${AppDateFormatter.formatShortDate(item.date)} • ${WeatherCodeMapper.getDescription(item.weatherCode)}',
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          TemperatureConverter.format(
                            item.maxTemperature,
                            unit: settingsViewModel.temperatureUnit,
                          ),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          TemperatureConverter.format(
                            item.minTemperature,
                            unit: settingsViewModel.temperatureUnit,
                          ),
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