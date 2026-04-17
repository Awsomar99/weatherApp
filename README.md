

*Used Open-Meteo API*

- Project Overview:
Flutter weather forecast app with location search, hourly/daily forecasts, offline cache, unit switching, and clean architecture principles.

The app allows users to:
	Search for cities / countries
	View current weather
	View hourly forecast
	View daily forecast
	Switch temperature units (°C / °F)
	Pull to refresh weather data
	Use cached weather data offline
	Persist selected location

- Architecture: 
The project follows an MVVM-inspired structure for clean separation of concerns.

MVVM Architecture:
	View = UI Screens.
	ViewModel = state management.
	Repository = abstracts data sources.
	Data sources = API + local cache.

- Provider State Managment:
simplicity, readability, lightweight dependency injection.

- SharedPref Local Storage:
SharedPreferences caching to improve startup speed and support offline access.
Cached Items:
	Selected location.
	Last successful weather response.

- Intelligent Refresh Strategy:
Uses cache when data is fresh, fetches API when stale, falls back to cache if network fails.
Fresh Cache -> Recently updated cache is reused.
Aging Cache -> Attempts API refresh, falls back to cache if request fails.
Stale Cache -> Attempts refresh immediately.
Offline Mode -> If no internet is available, cached weather is shown.

- Performance:
Used Consumer / Selector to reduce unnecessary rebuilds instead of watching full screen state.

- Testing:
Added unit tests for business logic and widget tests for UI states.

- Weather Code Mapping:
Because the API returns numeric weather codes instead of ready-made descriptions/icons.

- Folder Structure 
```
└── 📁lib
    └── 📁core
        └── 📁di
            ├── injection_container.dart
        └── 📁network
            ├── network_info.dart
        └── 📁utils
            ├── app_date_formatter.dart
            ├── cache_policy.dart
            ├── temperature_converter.dart
            ├── weather_code_mapper.dart
        └── 📁widgets
            ├── app_bar_widget.dart
            ├── app_empty_widget.dart
            ├── app_error_widget.dart
    └── 📁features
        └── 📁settings
            └── 📁presentation
                └── 📁views
                    ├── settings_screen.dart
        └── 📁splash
            └── 📁presentation
                └── 📁views
                    ├── splash_screen.dart
        └── 📁weather
            └── 📁data
                └── 📁datasources
                    ├── weather_local_data_source.dart
                    ├── weather_remote_data_source.dart
                └── 📁models
                    ├── daily_forecast_model.dart
                    ├── hourly_forecast_model.dart
                    ├── location_model.dart
                    ├── weather_model.dart
                └── 📁repositories
                    ├── weather_repository_impl.dart
            └── 📁domain
                └── 📁entities
                    ├── daily_forecast_entity.dart
                    ├── hourly_forecast_entity.dart
                    ├── location_entity.dart
                    ├── weather_entity.dart
                └── 📁repositories
                    ├── weather_repository.dart
                └── 📁usecases
                    ├── get_best_available_weather_usecase.dart
                    ├── get_cached_weather_usecase.dart
                    ├── get_saved_location_usecase.dart
                    ├── get_weather_usecase.dart
                    ├── refresh_weather_usecase.dart
                    ├── save_location_usecase.dart
                    ├── search_locations_usecase.dart
            └── 📁presentation
                └── 📁viewmodels
                    ├── location_viewmodel.dart
                    ├── settings_viewmodel.dart
                    ├── weather_viewmodel.dart
                └── 📁views
                    ├── daily_forecast_screen.dart
                    ├── hourly_forecast_screen.dart
                    ├── location_selection_screen.dart
                    ├── weather_dashboard_screen.dart
                └── 📁widgets
                    ├── weather_info_card.dart
                    ├── weather_status_banner.dart
    └── main.dart
```






