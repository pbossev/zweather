import 'temperature.dart';

class Location {
  double latitude;
  double longitude;
  String id;
  String name;
  String timezone;
  String? admin1;
  String country;
  Temperature? temperature;

  Location(
      {required this.latitude,
      required this.longitude,
      required this.id,
      required this.name,
      required this.timezone,
      required this.admin1,
      required this.country,
      this.temperature});

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'id': id,
        'name': name,
        'timezone': timezone,
        'admin1': admin1,
        'country': country,
        'temperature': temperature?.toJson(),
      };

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: json['latitude'],
        longitude: json['longitude'],
        id: json['id'].toString(),
        name: json['name'],
        timezone: json['timezone'],
        admin1: json['admin1'],
        country: json['country'],
        temperature: json['temperature'] is Map<String, dynamic>
            ? Temperature.fromJson(json['temperature'])
            : null,
      );
}
