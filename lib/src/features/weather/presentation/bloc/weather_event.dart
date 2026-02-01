part of 'weather_bloc.dart';

abstract class WeatherEvent {}

class GetWeatherEvent extends WeatherEvent {
  final String lat;
  final String lon;
  GetWeatherEvent({required this.lat, required this.lon});
}

class GetBatteryLevelEvent extends WeatherEvent {}
