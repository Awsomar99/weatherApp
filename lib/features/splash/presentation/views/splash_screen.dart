import 'package:flutter/material.dart';
import 'package:forecast/features/weather/presentation/views/weather_dashboard_screen.dart';
import 'package:provider/provider.dart';

import '../../../weather/presentation/viewmodels/location_viewmodel.dart';
import '../../../weather/presentation/viewmodels/weather_viewmodel.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  Future<void> _initialize() async {
    final locationViewModel = context.read<LocationViewModel>();
    final weatherViewModel = context.read<WeatherViewModel>();

    final savedLocation = locationViewModel.selectedLocation;

    await Future.delayed(const Duration(milliseconds: 1200));

    if (!mounted) return;

    if (savedLocation == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WeatherDashboardScreen(),
        ),
      );
      return;
    }

    await weatherViewModel.loadWeather(savedLocation);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const WeatherDashboardScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5B8DEF),
              Color(0xFF7B61FF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud_outlined,
              size: 86,
              color: Colors.white,
            ),
            SizedBox(height: 18),
            Text(
              'Weather App',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Offline-aware forecast',
              style: TextStyle(
                fontSize: 15,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 34),
            CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}