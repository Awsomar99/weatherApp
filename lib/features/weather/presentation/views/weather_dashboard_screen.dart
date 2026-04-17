import 'package:flutter/material.dart';
import 'package:forecast/core/widgets/app_bar_widget.dart';
import 'package:forecast/core/widgets/app_error_widget.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_date_formatter.dart';
import '../../../../core/utils/temperature_converter.dart';
import '../../../../core/utils/weather_code_mapper.dart';
import '../../../../core/widgets/app_empty_widget.dart';
import '../viewmodels/location_viewmodel.dart';
import '../viewmodels/weather_viewmodel.dart';
import '../widgets/weather_info_card.dart';
import '../widgets/weather_status_banner.dart';
import 'daily_forecast_screen.dart';
import 'hourly_forecast_screen.dart';
import 'location_selection_screen.dart';
import '../../../settings/presentation/views/settings_screen.dart';

class WeatherDashboardScreen extends StatelessWidget {
  const WeatherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomeAppBar(
        title: 'Weather Dashboard',
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Consumer2<WeatherViewModel, LocationViewModel>(
        builder: (context, weatherViewModel, locationViewModel, _) {
          final weather = weatherViewModel.weather;
          final selectedLocation = locationViewModel.selectedLocation;

          if (weatherViewModel.isLoading && weather == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (weatherViewModel.errorMessage != null && weather == null) {
            return AppErrorWidget(
              title: 'Could not load weather',
              subtitle: weatherViewModel.errorMessage,
              onRetry: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LocationSelectionScreen(),
                  ),
                );
              },
            );
          }

          if (weather == null || selectedLocation == null) {
            return AppEmptyWidget(
              icon: Icons.cloud_off,
              title: 'No weather data available',
              subtitle: 'Select a location to continue',
              action: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LocationSelectionScreen(),
                    ),
                  );
                },
                child: const Text('Select location'),
              ),
            );
          }

          final weatherDescription = WeatherCodeMapper.getDescription(
            weather.currentWeatherCode,
          );
          final weatherIcon = WeatherCodeMapper.getIcon(
            weather.currentWeatherCode,
          );

          return RefreshIndicator(
            onRefresh: () async {
              await context.read<WeatherViewModel>().refreshWeather(
                selectedLocation,
              );
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                WeatherStatusBanner(weatherViewModel: weatherViewModel),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF15575D), Color(0xFF165A60)],
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 28,
                          ),
                          Text(
                            '${weather.location.name}, ${weather.location.country}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                          'Last updated: ${AppDateFormatter.formatLastUpdated(weather.lastUpdated)}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: 12),
                       Selector<SettingsViewModel, String>(
                        selector: (_, vm) => vm.temperatureUnit,
                        builder: (context, unit, _) {
                          return Text(
                            TemperatureConverter.format(
                              weather.currentTemperature,
                              unit: unit,
                              fractionDigits: 1,
                            ),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 54,
                              fontWeight: FontWeight.bold,
                            
                            ),
                          );
                        },
                      ),
                      Icon(weatherIcon, color: Colors.white, size: 56),
                      const SizedBox(height: 5),
                      Text(
                        weatherDescription,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      
                      
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: WeatherInfoCard(
                        title: 'Humidity',
                        value: '${weather.currentHumidity}%',
                        icon: Icons.water_drop_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: WeatherInfoCard(
                        title: 'Wind',
                        value:
                            '${weather.currentWindSpeed.toStringAsFixed(1)} km/h',
                        icon: Icons.air,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Divider(),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.grey.shade200,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HourlyForecastScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Hourly Forecast',
                          style: TextStyle(color: Colors.black),
                          ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.grey.shade200,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const DailyForecastScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Daily Forecast',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.grey.shade200,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LocationSelectionScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Change Location',
                    style: TextStyle(color: Colors.black),
                    ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
