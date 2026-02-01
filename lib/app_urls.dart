class AppUrls {
  AppUrls._();
  static const String base = 'https://api.openweathermap.org';
  static const String getWeatherData =
      '$base/data/2.5/weather?lat={lat}&lon={lon}&appid={API key}';
}
