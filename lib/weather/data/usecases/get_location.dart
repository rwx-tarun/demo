import 'package:demo/weather/data/model/location.dart';
import 'package:demo/weather/data/repository/weather_repo_impl.dart';

class GetLocation {
  final WeatherRepoImpl weatherRepoImpl;

  GetLocation(this.weatherRepoImpl);
  Future<Location?> getLocation(String name) async {
    return weatherRepoImpl.getLocation(name);
  }
}
