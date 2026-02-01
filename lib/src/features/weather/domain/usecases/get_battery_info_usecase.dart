import 'package:dartz/dartz.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/repositories/battery_repo.dart';

import '../../../../core/error/failure.dart';

class GetBatteryInfoUsecase {
  final BatteryRepository repository;
  GetBatteryInfoUsecase({required this.repository});

  Future<Either<Failure, int>> call() async {
    return await repository.getBatteryLevel();
  }
}
