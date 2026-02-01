import 'package:dartz/dartz.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/entities/weather_entity.dart';

import '../../../../core/error/failure.dart';

abstract class WeatherRepository {
  Future<Either<Failure, WeatherEntity>> getWeather({
    required String lon,
    required String lat,
  });
}
