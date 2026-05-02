import 'package:demo/weather/data/model/location.dart';
import 'package:demo/weather/data/model/weather.dart';

abstract class WeatherRepoImpl {
  Future<Location?> getLocation(String name);
  Future<Weather?> getWeather(double latitude, double longitude);
}
