import 'package:demo/weather/data/model/location.dart';
import 'package:demo/weather/data/model/weather.dart';
import 'package:equatable/equatable.dart';

enum Status { initial, loading, success, error }

class WeatherState extends Equatable {
  final Location location;
  final double temperature;
  final int weatherCode;
  final Status status;

  WeatherState({
    required this.location,
    required this.temperature,
    required this.weatherCode,
    required this.status,
  });

  WeatherState copyWith({
    Location? location,
    double? temperature,
    int? weatherCode,
    Status? status,
  }) {
    return WeatherState(
      location: location ?? this.location,
      temperature: temperature ?? this.temperature,
      weatherCode: weatherCode ?? this.weatherCode,
      status: status ?? this.status,
    );
  }

  WeatherCondition get condition {
    if (weatherCode == 0) return WeatherCondition.clear;
    if (weatherCode > 0 && weatherCode < 49) return WeatherCondition.cloudy;
    if (weatherCode > 50 && weatherCode < 100) return WeatherCondition.rainy;
    if (weatherCode > 70 && weatherCode < 87) return WeatherCondition.snowy;
    return WeatherCondition.unknown;
  }

  @override
  List<Object?> get props => [location, weatherCode, temperature, status];
}
