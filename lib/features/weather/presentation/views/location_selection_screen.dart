import 'package:flutter/material.dart';
import 'package:forecast/core/widgets/app_bar_widget.dart';
import 'package:forecast/core/widgets/app_error_widget.dart';
import 'package:forecast/features/settings/presentation/views/settings_screen.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/app_empty_widget.dart';
import '../viewmodels/location_viewmodel.dart';
import '../viewmodels/weather_viewmodel.dart';
import 'weather_dashboard_screen.dart';

class LocationSelectionScreen extends StatelessWidget {
  const LocationSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomeAppBar(
        title:  'Select Location', 
        centerTitle: true, 
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
        ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Consumer<LocationViewModel>(
              builder: (context, locationViewModel, _) {
                return TextField(
                  controller: locationViewModel.searchController,
                  onChanged: (value) async {
                    await context.read<LocationViewModel>().searchLocations(
                      value, 
                    );
                  },
                  onSubmitted: (value) async {
                    await _handleSearch(context, value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search city or country',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            Selector<LocationViewModel, bool>(
              selector: (_, vm) => vm.hasSearchText,
              builder: (context, hasText, _) {
                if (!hasText) return const SizedBox.shrink();

                return Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      context.read<LocationViewModel>().clearSearch();
                    },
                    child: const Text('Clear'),
                  ),
                );
              },
            ),

            Expanded(
              child: Consumer<LocationViewModel>(
                builder: (context, locationViewModel, _) {
                  if (locationViewModel.isSearching) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (locationViewModel.errorMessage != null &&
                      locationViewModel.searchResults.isEmpty) {
                    return AppErrorWidget(
                      title: 'Location search failed',
                      subtitle: locationViewModel.errorMessage,
                    );
                  }

                  if (locationViewModel.searchResults.isEmpty) {
                    return const AppEmptyWidget(
                      icon: Icons.location_city,
                      title: 'Search for a city',
                      subtitle: 'Type a city or country name to continue',
                    );
                  }

                  return ListView.separated(
                    itemCount: locationViewModel.searchResults.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = locationViewModel.searchResults[index];

                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          title: Text(item.name),
                          subtitle: Text(
                            [
                              if (item.admin1 != null &&
                                  item.admin1!.isNotEmpty)
                                item.admin1!,
                              item.country,
                            ].join(', '),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios_rounded),
                          onTap: () async {
                            final selected = item.copyWith(isSelected: true);

                            await context
                                .read<LocationViewModel>()
                                .selectLocation(selected);

                            if (!context.mounted) return;

                            await context.read<WeatherViewModel>().loadWeather(
                              selected,
                            );

                            if (!context.mounted) return;

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const WeatherDashboardScreen(),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showCityNotFoundDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.location_off_outlined, color: Colors.redAccent),
              SizedBox(width: 8),
              Text('City not found'),
            ],
          ),
          content: const Text('Please enter a correct city or country name.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

 Future<void> _handleSearch(
  BuildContext context,
  String value,
) async {
  final locationVm = context.read<LocationViewModel>();
  final weatherVm = context.read<WeatherViewModel>();

  await locationVm.searchLocations(value);

  if (!context.mounted) return;

  final trimmed = value.trim().toLowerCase();

  if (trimmed.isEmpty) return;

  if (locationVm.searchResults.isEmpty && locationVm.errorMessage == null) {
    await _showCityNotFoundDialog(context);
    return;
  }

  // Auto-select only when there is exactly one strong match
  if (locationVm.searchResults.length == 1) {
    final item = locationVm.searchResults.first;

    final name = item.name.toLowerCase();
    final country = item.country.toLowerCase();
    final admin1 = item.admin1?.toLowerCase() ?? '';

    final isStrongMatch =
        name == trimmed ||
        country == trimmed ||
        admin1 == trimmed ||
        name.contains(trimmed);

    if (isStrongMatch) {
      final selected = item.copyWith(isSelected: true);

      await locationVm.selectLocation(selected);

      if (!context.mounted) return;

      await weatherVm.loadWeather(selected);

      if (!context.mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WeatherDashboardScreen(),
        ),
      );
    }
  }
}
}
