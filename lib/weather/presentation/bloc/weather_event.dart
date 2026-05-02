class WeatherEvent {}

class OnLocationUpdate extends WeatherEvent {
  final String name;
  OnLocationUpdate({required this.name});
}
