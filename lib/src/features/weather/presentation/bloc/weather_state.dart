// part of 'weather_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/global/data_state.dart';
import '../../domain/entities/weather_entity.dart';

part 'weather_state.freezed.dart';

@freezed
abstract class WeatherState with _$WeatherState {
  // final DataState<WeatherEntity> weather;
  // final DataState<int> batteryLevel;

  const factory WeatherState({
    DataState<WeatherEntity>? weather,
    DataState<int>? batteryLevel,
  }) = _WeatherState;
}
