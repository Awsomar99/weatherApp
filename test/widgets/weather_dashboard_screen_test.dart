import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forecast/features/weather/domain/entities/location_entity.dart';
import 'package:forecast/features/weather/domain/entities/weather_entity.dart';
import 'package:forecast/features/weather/presentation/viewmodels/location_viewmodel.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:forecast/features/weather/presentation/viewmodels/weather_viewmodel.dart';
import 'package:forecast/features/weather/presentation/views/weather_dashboard_screen.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

class MockWeatherViewModel extends Mock
    with ChangeNotifier
    implements WeatherViewModel {}

class MockLocationViewModel extends Mock
    with ChangeNotifier
    implements LocationViewModel {}

class MockSettingsViewModel extends Mock
    with ChangeNotifier
    implements SettingsViewModel {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockWeatherViewModel weatherViewModel;
  late MockLocationViewModel locationViewModel;
  late MockSettingsViewModel settingsViewModel;

  final testLocation = const LocationEntity(
    name: 'Test City',
    country: 'Test Country',
    latitude: 10,
    longitude: 20,
    isSelected: true,
  );

  final testWeather = WeatherEntity(
    location: testLocation,
    currentTemperature: 30,
    currentHumidity: 55,
    currentWeatherCode: 1,
    currentWindSpeed: 10,
    lastUpdated: DateTime(2026, 4, 16, 10, 30),
    hourlyForecast: const [],
    dailyForecast: const [],
  );

  setUp(() {
    weatherViewModel = MockWeatherViewModel();
    locationViewModel = MockLocationViewModel();
    settingsViewModel = MockSettingsViewModel();

    when(() => weatherViewModel.weather).thenReturn(testWeather);
    when(() => weatherViewModel.isLoading).thenReturn(false);
    when(() => weatherViewModel.isRefreshing).thenReturn(false);
    when(() => weatherViewModel.isFromCache).thenReturn(false);
    when(() => weatherViewModel.errorMessage).thenReturn(null);
    when(() => weatherViewModel.hasLoadedOnce).thenReturn(true);
    when(() => weatherViewModel.hasWeather).thenReturn(true);

    when(() => locationViewModel.selectedLocation).thenReturn(testLocation);

    when(() => settingsViewModel.temperatureUnit).thenReturn('C');
    when(() => settingsViewModel.isDarkMode).thenReturn(false);
  });

  testWidgets('shows city name on dashboard', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<WeatherViewModel>.value(
            value: weatherViewModel,
          ),
          ChangeNotifierProvider<LocationViewModel>.value(
            value: locationViewModel,
          ),
          ChangeNotifierProvider<SettingsViewModel>.value(
            value: settingsViewModel,
          ),
        ],
        child: const MaterialApp(
          home: WeatherDashboardScreen(),
        ),
      ),
    );

    expect(find.text('Test City'), findsOneWidget);
  });
}