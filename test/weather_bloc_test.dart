import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weather_app_clean_arch/src/core/error/failure.dart';
import 'package:weather_app_clean_arch/src/core/global/data_state.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/usecases/get_battery_info_usecase.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/usecases/get_weather_usecase.dart';
import 'package:weather_app_clean_arch/src/features/weather/presentation/bloc/weather_bloc.dart';
import 'package:weather_app_clean_arch/src/features/weather/presentation/bloc/weather_state.dart';

class MockGetWeatherUseCase extends Mock implements GetWeatherUseCase {}

class MockGetBatteryInfoUsecase extends Mock implements GetBatteryInfoUsecase {}

void main() {
  late MockGetWeatherUseCase weatherUseCase;
  late MockGetBatteryInfoUsecase batteryUseCase;
  late WeatherBloc bloc;

  setUp(() {
    weatherUseCase = MockGetWeatherUseCase();
    batteryUseCase = MockGetBatteryInfoUsecase();
    bloc = WeatherBloc(
      getWeatherUseCase: weatherUseCase,
      getBatteryInfoUsecase: batteryUseCase,
    );
  });

  group('WeatherBloc', () {
    test('initial state has null DataStates', () {
      expect(bloc.state.weather, isNull);
      expect(bloc.state.batteryLevel, isNull);
    });

    test('emits loading then data for GetWeatherEvent success', () async {
      when(
        () => weatherUseCase(
          lat: any(named: 'lat'),
          lon: any(named: 'lon'),
        ),
      ).thenAnswer(
        (_) async => Right(
          const WeatherEntity(
            temperature: 25,
            tempMin: 20,
            tempMax: 30,
            feelsLike: 24,
            humidity: 60,
            windSpeed: 5,
            weatherMain: 'Clear',
            weatherDescription: 'clear sky',
            cloudPercentage: 0,
            country: 'US',
          ),
        ),
      );

      final expected = [
        const WeatherState(weather: DataState(isLoading: true)),
        WeatherState(
          weather: DataState(
            data: const WeatherEntity(
              temperature: 25,
              tempMin: 20,
              tempMax: 30,
              feelsLike: 24,
              humidity: 60,
              windSpeed: 5,
              weatherMain: 'Clear',
              weatherDescription: 'clear sky',
              cloudPercentage: 0,
              country: 'US',
            ),
          ),
        ),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(GetWeatherEvent(lat: '1.0', lon: '2.0'));
    });

    test('emits loading then error for GetWeatherEvent failure', () async {
      when(
        () => weatherUseCase(
          lat: any(named: 'lat'),
          lon: any(named: 'lon'),
        ),
      ).thenAnswer((_) async => Left(ServerFailure()));

      final expected = [
        const WeatherState(weather: DataState(isLoading: true)),
        WeatherState(
          weather: DataState(
            errorMessage: 'Server crashed, please try again later',
          ),
        ),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(GetWeatherEvent(lat: '1.0', lon: '2.0'));
    });

    test('emits loading then data for GetBatteryLevelEvent success', () async {
      when(() => batteryUseCase()).thenAnswer((_) async => Right(87));

      final expected = [
        const WeatherState(batteryLevel: DataState(isLoading: true)),
        const WeatherState(batteryLevel: DataState(data: 87)),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(GetBatteryLevelEvent());
    });

    test('emits loading then error for GetBatteryLevelEvent failure', () async {
      when(
        () => batteryUseCase(),
      ).thenAnswer((_) async => Left(PlatformFailure('Platform error')));

      final expected = [
        const WeatherState(batteryLevel: DataState(isLoading: true)),
        const WeatherState(
          batteryLevel: DataState(errorMessage: 'Platform error'),
        ),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(GetBatteryLevelEvent());
    });

    test('updates both fields when events dispatched sequentially', () async {
      when(
        () => weatherUseCase(
          lat: any(named: 'lat'),
          lon: any(named: 'lon'),
        ),
      ).thenAnswer(
        (_) async => Right(
          const WeatherEntity(
            temperature: 25,
            tempMin: 20,
            tempMax: 30,
            feelsLike: 24,
            humidity: 60,
            windSpeed: 5,
            weatherMain: 'Clear',
            weatherDescription: 'clear sky',
            cloudPercentage: 0,
            country: 'US',
          ),
        ),
      );
      when(() => batteryUseCase()).thenAnswer((_) async => Right(50));

      final weatherLoaded = WeatherState(
        weather: DataState(
          data: const WeatherEntity(
            temperature: 25,
            tempMin: 20,
            tempMax: 30,
            feelsLike: 24,
            humidity: 60,
            windSpeed: 5,
            weatherMain: 'Clear',
            weatherDescription: 'clear sky',
            cloudPercentage: 0,
            country: 'US',
          ),
        ),
      );

      final expected = [
        const WeatherState(weather: DataState(isLoading: true)),
        weatherLoaded,
        WeatherState(
          weather: weatherLoaded.weather,
          batteryLevel: const DataState(isLoading: true),
        ),
        WeatherState(
          weather: weatherLoaded.weather,
          batteryLevel: const DataState(data: 50),
        ),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(GetWeatherEvent(lat: '1.0', lon: '2.0'));
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(GetBatteryLevelEvent());
    });
  });
}
