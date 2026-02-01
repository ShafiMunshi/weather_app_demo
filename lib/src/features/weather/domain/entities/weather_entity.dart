import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_entity.freezed.dart';

@freezed
abstract class WeatherEntity with _$WeatherEntity {
  const factory WeatherEntity({
    required double temperature,
    required double tempMin,
    required double tempMax,
    required double feelsLike,
    required int humidity,
    required double windSpeed,
    required String weatherMain, // e.g. Haze
    required String weatherDescription, // e.g. haze
    required int cloudPercentage,
    required String country,
  }) = _WeatherEntity;
}
