import 'package:flutter/material.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import 'core/di/injection_container.dart';
import 'features/splash/presentation/views/splash_screen.dart';
import 'features/weather/presentation/viewmodels/location_viewmodel.dart';
import 'features/weather/presentation/viewmodels/weather_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<WeatherViewModel>(
          create: (_) => sl<WeatherViewModel>(),
        ),
        ChangeNotifierProvider<LocationViewModel>(
          create: (_) => sl<LocationViewModel>()..loadSavedLocation(),
        ),
        ChangeNotifierProvider<SettingsViewModel>(
          create: (_) => sl<SettingsViewModel>()..loadSettings(),
        ),
      ],
      child: Consumer<SettingsViewModel>(
        builder: (context, settingsViewModel, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            themeMode:
                settingsViewModel.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}