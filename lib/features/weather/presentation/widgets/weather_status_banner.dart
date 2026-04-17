import 'package:flutter/material.dart';

import '../viewmodels/weather_viewmodel.dart';

class WeatherStatusBanner extends StatelessWidget {
  final WeatherViewModel weatherViewModel;

  const WeatherStatusBanner({
    super.key,
    required this.weatherViewModel,
  });

  @override
  Widget build(BuildContext context) {
    if (weatherViewModel.isRefreshing) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Row(
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Refreshing weather...',
                style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black),
                ),
            ),
          ],
        ),
      );
    }

    if (weatherViewModel.isFromCache) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Row(
          children: [
            Icon(Icons.offline_bolt_outlined, size: 18, color: Colors.orange),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Showing cached weather data',
                style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black),
                ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}