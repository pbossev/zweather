import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:zweather/models/location.dart';
import 'package:zweather/models/db.dart';
import 'package:zweather/models/temperature.dart';

Future<File> get _localFile async {
  return File(
      '${(await getApplicationDocumentsDirectory()).path}/database.json');
}

Future<DB?> zRead() async {
  try {
    final file = await _localFile;
    final content = await file.readAsString();
    return DB.fromJson(json.decode(content));
  } catch (e) {
    return null;
  }
}

Future<File?> zWrite(String json) async {
  final file = await _localFile;
  return file.writeAsString(json);
}

Future<File?> init() async {
  return await zWrite(await rootBundle.loadString('assets/json/init.json'));
}

Future<File?> zAddLocation(String id) async {
  var db = await zRead();
  final response = await http.get(Uri(
      scheme: 'https',
      host: 'geocoding-api.open-meteo.com',
      path: '/v1/get',
      queryParameters: {'id': id}));
  db!.locations[id] = Location.fromJson(json.decode(response.body));
  return await zWrite(json.encode(db.toJson()));
}

Future<File?> zDeleteLocation(String id) async {
  var db = await zRead();
  db!.locations.remove(id);
  return await zWrite(json.encode(db.toJson()));
}

Future<Location?> zGetLocation(String id) async {
  var db = await zRead();
  return db?.locations[id];
}

Future<Map<String, Location?>?> zGetLocations() async {
  var db = await zRead();
  return db?.locations;
}

Future<File?> zUpdate() async {
  var db = await zRead();
  for (var e in db!.locations.keys) {
    final response = await http.get(Uri(
        scheme: 'https',
        host: 'api.open-meteo.com',
        path: '/v1/forecast',
        queryParameters: {
          'latitude': db.locations[e]?.latitude.toString(),
          'longitude': db.locations[e]?.longitude.toString(),
          'hourly': [
            'weathercode',
            'temperature_2m',
            'apparent_temperature',
            'cloudcover',
            'dewpoint_2m',
            'windspeed_10m',
            'winddirection_10m',
            'windgusts_10m'
          ],
          'daily': [
            'weathercode',
            'temperature_2m_max',
            'temperature_2m_min',
            'sunrise',
            'sunset',
            'precipitation_sum',
            'rain_sum',
            'showers_sum',
            'snowfall_sum'
          ],
          'temperature_unit': db.units.temperatureUnit,
          'windspeed_unit': db.units.windspeedUnit,
          'precipitation_unit': db.units.precipitationUnit,
          'timeformat': 'unixtime',
          'timezone': db.locations[e]?.timezone
        }));
    //https://api.open-meteo.com/v1/forecast?latitude=40.71&longitude=-74.01&hourly=temperature_2m,apparent_temperature,weathercode,cloudcover,dewpoint_2m,windspeed_10m,winddirection_10m,windgusts_10m&daily=weathercode,temperature_2m_max,temperature_2m_min,sunrise,sunset,precipitation_sum,rain_sum,showers_sum,snowfall_sum&timeformat=unixtime&timezone=America%2FNew_York
    db.locations[e]?.temperature =
        Temperature.fromJson(json.decode(response.body));
  }
  return await zWrite(json.encode(db.toJson()));
}

Future<File?> changeTheme(int themeInt) async {
  var db = await zRead();
  db!.themeType = themeTypes[themeInt]!;
  return await zWrite(json.encode(db.toJson()));
}

Future<ThemeMode?> getTheme() async {
  var db = await zRead();
  return themeTypes[db?.themeType] ?? ThemeMode.system;
}
