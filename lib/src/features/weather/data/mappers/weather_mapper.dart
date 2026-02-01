import 'package:weather_app_clean_arch/src/features/weather/data/models/weather_model.dart';

import '../../domain/entities/weather_entity.dart';

extension WeatherMapper on WeatherResponse {
  WeatherEntity toEntity() {
    return WeatherEntity(
      temperature: main.temp,
      tempMin: main.tempMin,
      tempMax: main.tempMax,
      feelsLike: main.feelsLike,
      humidity: main.humidity,
      windSpeed: wind.speed,
      weatherMain: weather.isNotEmpty ? weather[0].main : '',
      weatherDescription: weather.isNotEmpty ? weather[0].description : '',
      cloudPercentage: clouds.all,
      country: sys.country,
    );
  }
}
