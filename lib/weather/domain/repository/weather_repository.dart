import 'package:demo/weather/data/model/location.dart';
import 'package:demo/weather/data/model/weather.dart';
import 'package:demo/weather/data/repository/weather_repo_impl.dart';

class WeatherRepository implements WeatherRepoImpl {
  final WeatherRepoImpl weatherRepoImpl;
  WeatherRepository({required this.weatherRepoImpl});

  @override
  Future<Location?> getLocation(String name) {
    return weatherRepoImpl.getLocation(name);
  }

  @override
  Future<Weather?> getWeather(double latitude, double longitude) {
    return weatherRepoImpl.getWeather(latitude, longitude);
  }
}
