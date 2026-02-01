import 'package:dart_mappable/dart_mappable.dart';

part 'weather_model.mapper.dart';

@MappableClass(generateMethods: GenerateMethods.decode)
class WeatherResponse with WeatherResponseMappable {
  final MainDto main;
  final List<WeatherDto> weather;
  final WindDto wind;
  final CloudsDto clouds;
  final SysDto sys;

  const WeatherResponse({
    required this.main,
    required this.weather,
    required this.wind,
    required this.clouds,
    required this.sys,
  });

  static const fromJson = WeatherResponseMapper.fromJson;
}

@MappableClass(generateMethods: GenerateMethods.decode)
class MainDto with MainDtoMappable {
  final double temp;
  @MappableField(key: 'feels_like')
  final double feelsLike;
  @MappableField(key: 'temp_min')
  final double tempMin;
  @MappableField(key: 'temp_max')
  final double tempMax;
  final int humidity;

  const MainDto({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
  });
}

@MappableClass(generateMethods: GenerateMethods.decode)
class WeatherDto with WeatherDtoMappable {
  final String main;
  final String description;

  const WeatherDto({required this.main, required this.description});
}

@MappableClass(generateMethods: GenerateMethods.decode)
class WindDto with WindDtoMappable {
  final double speed;

  const WindDto({required this.speed});
}

@MappableClass(generateMethods: GenerateMethods.decode)
class CloudsDto with CloudsDtoMappable {
  final int all;

  const CloudsDto({required this.all});
}

@MappableClass(generateMethods: GenerateMethods.decode)
class SysDto with SysDtoMappable {
  final String country;

  const SysDto({required this.country});
}
