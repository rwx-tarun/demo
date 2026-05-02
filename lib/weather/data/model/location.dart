class Location {
  final double latitude;
  final double longitude;
  final String name;
  final int id;

  Location({
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.id,
  });

  factory Location.fromJson(Map data) {
    return Location(
      latitude: data['latitude'],
      longitude: data['longitude'],
      name: data['name'],
      id: data['id'],
    );
  }
}
