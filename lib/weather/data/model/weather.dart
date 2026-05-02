enum WeatherCondition { clear, rainy, cloudy, snowy, unknown }

class Weather {
  final double temperature;
  final int weathercode;

  Weather({required this.temperature, required this.weathercode});

  factory Weather.fromJson(Map data) {
    return Weather(
      temperature: data['temperature'],
      weathercode: data['weathercode'],
    );
  }
}
