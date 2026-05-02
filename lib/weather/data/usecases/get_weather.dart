import 'package:demo/weather/data/model/weather.dart';
import 'package:demo/weather/data/repository/weather_repo_impl.dart';

class GetWeather {
  final WeatherRepoImpl weatherRepoImpl;

  GetWeather(this.weatherRepoImpl);
  Future<Weather?> getWeather(double latitude, double longitude) {
    return weatherRepoImpl.getWeather(latitude, longitude);
  }
}
