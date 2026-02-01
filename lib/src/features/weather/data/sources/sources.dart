import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:weather_app_clean_arch/app_urls.dart';
import 'package:weather_app_clean_arch/src/core/error/exceptions.dart';
import 'package:weather_app_clean_arch/src/features/weather/data/models/weather_model.dart';

class WeatherRemoteDataSource {
  final http.Client client;
  final String apiKey;
  WeatherRemoteDataSource({required this.client, required this.apiKey});

  Future<WeatherResponse> fetchWeather({
    required String lat,
    required String lon,
  }) async {
    final url = Uri.parse(
      AppUrls.getWeatherData,
    ).replace(queryParameters: {'lon': lon, 'lat': lat, 'appid': apiKey});

    final response = await client.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    log(response.body);

    if (response.statusCode == 200) {
      return WeatherResponse.fromJson(response.body);
    } else {
      throw ServerExceptions(statusCode: response.statusCode);
    }
  }
}
