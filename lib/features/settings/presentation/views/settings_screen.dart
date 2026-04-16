import 'package:flutter/material.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:provider/provider.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsViewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Temperature Unit',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment<String>(
                value: 'C',
                label: Text('Celsius'),
              ),
              ButtonSegment<String>(
                value: 'F',
                label: Text('Fahrenheit'),
              ),
            ],
            selected: {settingsViewModel.temperatureUnit},
            onSelectionChanged: (value) {
              context
                  .read<SettingsViewModel>()
                  .setTemperatureUnit(value.first);
            },
          ),
          const SizedBox(height: 24),
          SwitchListTile(
            value: settingsViewModel.isDarkMode,
            onChanged: (value) {
              context.read<SettingsViewModel>().toggleTheme(value);
            },
            title: const Text('Dark Mode'),
          ),
        ],
      ),
    );
  }
}