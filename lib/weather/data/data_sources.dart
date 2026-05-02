import 'dart:convert';

import 'package:demo/weather/data/model/location.dart';
import 'package:demo/weather/data/model/weather.dart';
import 'package:demo/weather/data/repository/weather_repo_impl.dart';
import 'package:http/http.dart' as httpClient;

const _baseUrlWeather = 'api.open-meteo.com';
const _baseUrlGeocoding = 'geocoding-api.open-meteo.com';

class WeatherAPI implements WeatherRepoImpl {
  @override
  Future<Location?> getLocation(String name) async {
    try {
      final locationRequest = Uri.https(_baseUrlGeocoding, '/v1/search', {
        'name': name,
        'count': '1',
      });

      final locationResponse = await httpClient.get(locationRequest);
      final locationJson = jsonDecode(locationResponse.body) as Map;

      final results = locationJson['results'] as List;

      return Location.fromJson(results.first as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Weather?> getWeather(double latitude, double longitude) async {
    final weatherRequest = Uri.https(_baseUrlWeather, 'v1/forecast', {
      'latitude': '$latitude',
      'longitude': '$longitude',
      'current_weather': 'true',
    });

    final weatherResponse = await httpClient.get(weatherRequest);
    if (weatherResponse == null) return null;

    final bodyJson = jsonDecode(weatherResponse.body) as Map<String, dynamic>;

    final weatherJson = bodyJson['current_weather'] as Map<String, dynamic>;

    return Weather.fromJson(weatherJson);
  }
}
