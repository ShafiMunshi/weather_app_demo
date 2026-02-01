import 'package:dartz/dartz.dart';
import 'package:weather_app_clean_arch/src/core/error/failure.dart';

abstract class BatteryRepository {
  Future<Either<Failure, int>> getBatteryLevel();
}
