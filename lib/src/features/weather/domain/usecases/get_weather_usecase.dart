import 'package:dartz/dartz.dart';
import 'package:weather_app_clean_arch/src/core/error/failure.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/entities/weather_entity.dart';

import '../repositories/weather_repo.dart';

class GetWeatherUseCase {
  final WeatherRepository repository;

  GetWeatherUseCase({required this.repository});
  Future<Either<Failure, WeatherEntity>> call({
    required String lon,
    required String lat,
  }) async {
    return await repository.getWeather(lon: lon, lat: lat);
  }
}
