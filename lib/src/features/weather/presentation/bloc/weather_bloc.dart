import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_clean_arch/src/core/error/failure.dart';
import 'package:weather_app_clean_arch/src/core/global/data_state.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/usecases/get_battery_info_usecase.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/usecases/get_weather_usecase.dart';
import 'package:weather_app_clean_arch/src/features/weather/presentation/bloc/weather_state.dart';

part 'weather_event.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeatherUseCase getWeatherUseCase;
  final GetBatteryInfoUsecase getBatteryInfoUsecase;
  WeatherBloc({
    required this.getWeatherUseCase,
    required this.getBatteryInfoUsecase,
  }) : super(const WeatherState()) {
    on<GetWeatherEvent>((event, emit) async {
      emit(state.copyWith(weather: const DataState(isLoading: true)));

      final result = await getWeatherUseCase(lat: event.lat, lon: event.lon);

      result.fold(
        (failure) {
          final message = switch (failure) {
            ServerFailure() => 'Server crashed, please try again later',
            NetworkFailure() => 'No internet connection',
            _ => 'Unexpected error',
          };
          emit(state.copyWith(weather: DataState(errorMessage: message)));
        },
        (weather) {
          emit(state.copyWith(weather: DataState(data: weather)));
        },
      );
    });

    on<GetBatteryLevelEvent>((event, emit) async {
      emit(state.copyWith(batteryLevel: const DataState(isLoading: true)));

      final result = await getBatteryInfoUsecase();

      result.fold(
        (failure) {
          final message = switch (failure) {
            PlatformFailure() => (failure as PlatformFailure).message,
            NetworkFailure() => 'No internet connection',
            _ => 'Unexpected error',
          };
          emit(state.copyWith(batteryLevel: DataState(errorMessage: message)));
        },
        (level) {
          emit(state.copyWith(batteryLevel: DataState(data: level)));
        },
      );
    });
  }
}
