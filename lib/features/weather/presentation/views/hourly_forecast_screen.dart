import 'package:flutter/material.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_date_formatter.dart';
import '../../../../core/utils/temperature_converter.dart';
import '../../../../core/utils/weather_code_mapper.dart';
import '../../../../core/widgets/app_empty_widget.dart';
import '../../domain/entities/hourly_forecast_entity.dart';
import '../viewmodels/weather_viewmodel.dart';

class HourlyForecastScreen extends StatelessWidget {
  const HourlyForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hourly Forecast'),
        centerTitle: true,
      ),
      body: Selector<WeatherViewModel, List<HourlyForecastEntity>>(
        selector: (_, vm) => vm.weather?.hourlyForecast ?? const [],
        builder: (context, hourlyForecast, _) {
          if (hourlyForecast.isEmpty) {
            return const AppEmptyWidget(
              icon: Icons.schedule,
              title: 'No hourly forecast available',
              subtitle: 'Try refreshing or selecting another location',
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: hourlyForecast.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = hourlyForecast[index];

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
                  trailing: Selector<SettingsViewModel, String>(
                    selector: (_, vm) => vm.temperatureUnit,
                    builder: (context, unit, _) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            TemperatureConverter.format(
                              item.temperature,
                              unit: unit,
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
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}