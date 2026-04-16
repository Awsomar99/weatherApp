import 'dart:convert';

import 'package:http/http.dart' as https;

import '../models/location_model.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<List<LocationModel>> searchLocations(String query);

  Future<WeatherModel> getWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  });
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final https.Client client;

  WeatherRemoteDataSourceImpl({required this.client});

  static const String _forecastBaseUrl =
      'api.open-meteo.com';
  static const String _searchBaseUrl =
      'geocoding-api.open-meteo.com';

  @override
  Future<List<LocationModel>> searchLocations(String query) async {
    final uri = Uri.https(
      _searchBaseUrl,
      '/v1/search',
      {
        'name': query,
        'count': '10',
        'language': 'en',
        'format': 'json',
      },
    );

    final response = await client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to search locations');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>? ?? [];

    return results
        .map((e) => LocationModel.fromGeocodingJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<WeatherModel> getWeather({
    required double latitude,
    required double longitude,
    required String locationName,
    required String country,
    String? admin1,
    String? timezone,
  }) async {
    final uri = Uri.https(
      _forecastBaseUrl,
      '/v1/forecast',
      {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current':
            'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
        'hourly':
            'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
        'timezone': 'auto',
      },
    );

    final response = await client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch weather');
    }

    final location = LocationModel(
      name: locationName,
      country: country,
      latitude: latitude,
      longitude: longitude,
      admin1: admin1,
      timezone: timezone,
      isSelected: true,
    );

    final json = jsonDecode(response.body) as Map<String, dynamic>;

    return WeatherModel.fromApiJson(
      json: json,
      location: location,
    );
  }
}