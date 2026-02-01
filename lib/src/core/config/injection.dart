library dependency_injection;

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:weather_app_clean_arch/src/core/platform/method_channel.dart';
import 'package:weather_app_clean_arch/src/features/weather/data/implements/battery_repo_impl.dart';
import 'package:weather_app_clean_arch/src/features/weather/data/sources/sources.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/repositories/battery_repo.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/repositories/repositories.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/usecases/get_battery_info_usecase.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/usecases/get_weather_usecase.dart';
import 'package:weather_app_clean_arch/src/features/weather/presentation/bloc/weather_bloc.dart';

import '../../features/weather/data/implements/weather_repo_impl.dart';

final sl = GetIt.instance;

class DependencyInjection {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();

    final env = DotEnv();
    await env.load(fileName: '.env');

    // Bloc
    sl.registerFactory(
      () => WeatherBloc(getWeatherUseCase: sl(), getBatteryInfoUsecase: sl()),
    );

    // Usecase
    sl.registerLazySingleton(() => GetWeatherUseCase(repository: sl()));
    sl.registerLazySingleton(() => GetBatteryInfoUsecase(repository: sl()));

    // Repository
    sl.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImp(network: sl(), remoteDataSource: sl()),
    );
    sl.registerLazySingleton<BatteryRepository>(
      () => BatteryRepoImpl(appChannel: sl()),
    );

    // Remote Data source
    sl.registerLazySingleton(
      () => WeatherRemoteDataSource(client: sl(), apiKey: env.get("API_KEY")),
    );

    sl.registerLazySingleton(() => AppChannel());

    // External dependency
    sl.registerLazySingleton(() => http.Client());
    sl.registerLazySingleton(() => InternetConnection());
  }
}
