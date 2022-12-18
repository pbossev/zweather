import 'package:http/http.dart' as http;
import 'package:zweather/models/location.dart';
import 'dart:convert';

Future<List<Location>> zFutureSearchSuggestions(String text) async {
  final response = await http.get(Uri(
      scheme: 'https',
      host: 'geocoding-api.open-meteo.com',
      path: '/v1/search',
      queryParameters: {'name': text}));

  final list = <Location>[];

  if (response.statusCode == 200 &&
      json.decode(response.body)?['results'] != null) {
    for (var e in json.decode(response.body)['results']) {
      try {
        list.add(Location.fromJson(e));
      } catch (_) {}
    }
    return list;
  } else {
    return list;
  }
}
