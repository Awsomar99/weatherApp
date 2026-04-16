import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:forecast/features/weather/presentation/viewmodels/settings_viewmodel.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/weather/data/datasources/weather_local_data_source.dart';
import '../../features/weather/data/datasources/weather_remote_data_source.dart';
import '../../features/weather/data/repositories/weather_repository_impl.dart';
import '../../features/weather/domain/repositories/weather_repository.dart';
import '../../features/weather/domain/usecases/get_best_available_weather_usecase.dart';
import '../../features/weather/domain/usecases/get_saved_location_usecase.dart';
import '../../features/weather/domain/usecases/refresh_weather_usecase.dart';
import '../../features/weather/domain/usecases/save_location_usecase.dart';
import '../../features/weather/domain/usecases/search_locations_usecase.dart';
import '../../features/weather/presentation/viewmodels/location_viewmodel.dart';
import '../../features/weather/presentation/viewmodels/weather_viewmodel.dart';
import '../network/network_info.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  final prefs = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(() => prefs);
  sl.registerLazySingleton<http.Client>(() => http.Client());
 

  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(connectivity: sl<Connectivity>()),
  );

  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(client: sl<http.Client>()),
  );

  sl.registerLazySingleton<WeatherLocalDataSource>(
    () => WeatherLocalDataSourceImpl(prefs: sl<SharedPreferences>()),
  );

 sl.registerLazySingleton<WeatherRepository>(
  () => WeatherRepositoryImpl(
    remoteDataSource: sl<WeatherRemoteDataSource>(),
    localDataSource: sl<WeatherLocalDataSource>(),
  ),
);

  sl.registerLazySingleton(
    () => SearchLocationsUseCase(sl<WeatherRepository>()),
  );
  sl.registerLazySingleton(
    () => GetBestAvailableWeatherUseCase(sl<WeatherRepository>()),
  );
  sl.registerLazySingleton(
    () => RefreshWeatherUseCase(sl<WeatherRepository>()),
  );
  sl.registerLazySingleton(
    () => SaveLocationUseCase(sl<WeatherRepository>()),
  );
  sl.registerLazySingleton(
    () => GetSavedLocationUseCase(sl<WeatherRepository>()),
  );

  sl.registerFactory(
    () => WeatherViewModel(
      getBestAvailableWeatherUseCase: sl<GetBestAvailableWeatherUseCase>(),
      refreshWeatherUseCase: sl<RefreshWeatherUseCase>(),
    ),
  );

  sl.registerFactory(
    () => LocationViewModel(
      searchLocationsUseCase: sl<SearchLocationsUseCase>(),
      saveLocationUseCase: sl<SaveLocationUseCase>(),
      getSavedLocationUseCase: sl<GetSavedLocationUseCase>(),
    ),
  );

  sl.registerFactory(
    () => SettingsViewModel(
      prefs: sl<SharedPreferences>(),
    ),
  );
}