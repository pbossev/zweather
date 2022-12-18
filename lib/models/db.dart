import 'location.dart';
import 'package:flutter/material.dart';

final Map<int, ThemeMode> themeTypes = {
  0: ThemeMode.dark,
  1: ThemeMode.light,
  2: ThemeMode.system,
};

class DB {
  ThemeMode themeType;
  Map<String, Location?> locations;
  Units units;

  DB({
    required this.themeType,
    required this.locations,
    required this.units,
  });

  @override
  String toString() {
    return 'DB: $locations, $themeType, ${units.temperatureUnit}, ${units.windspeedUnit}, ${units.precipitationUnit}';
  }

  Map<String, dynamic> toJson() => {
        'themeType':
            themeTypes.map((key, value) => MapEntry(value, key))[themeType],
        'locations':
            locations.map((key, value) => MapEntry(key, value?.toJson())),
        'units': units.toJson(),
      };

  factory DB.fromJson(Map<String, dynamic> json) => DB(
        themeType: themeTypes[json['themeType']]!,
        locations: Map<String, Location?>.from(json['locations'].map((key,
                value) =>
            MapEntry(key, value == null ? null : Location.fromJson(value)))),
        units: Units.fromJson(json['units']),
      );
}

class Units {
  String temperatureUnit;
  String windspeedUnit;
  String precipitationUnit;
  bool hr24;
  Units({
    required this.temperatureUnit,
    required this.windspeedUnit,
    required this.precipitationUnit,
    required this.hr24,
  });

  factory Units.fromJson(Map<String, dynamic> json) => Units(
      temperatureUnit: json["temperature_unit"],
      windspeedUnit: json["windspeed_unit"],
      precipitationUnit: json["precipitation_unit"],
      hr24: json["hr24"]);

  Map<String, dynamic> toJson() => {
        "temperature_unit": temperatureUnit,
        "windspeed_unit": windspeedUnit,
        "precipitation_unit": precipitationUnit,
        "hr24": hr24
      };
}
