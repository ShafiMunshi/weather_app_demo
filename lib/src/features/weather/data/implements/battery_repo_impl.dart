import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:weather_app_clean_arch/src/core/error/failure.dart';
import 'package:weather_app_clean_arch/src/core/platform/method_channel.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/repositories/battery_repo.dart';

class BatteryRepoImpl implements BatteryRepository {
  final AppChannel appChannel;

  BatteryRepoImpl({required this.appChannel});
  @override
  Future<Either<Failure, int>> getBatteryLevel() async {
    try {
      final result = await appChannel.getBatteryLevel();
      return Future.value(Right(result));
    } on PlatformException catch (e) {
      return Future.value(Left(PlatformFailure(e.message.toString())));
    }
  }
}
