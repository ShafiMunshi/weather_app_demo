import 'package:flutter/services.dart';

class AppChannel {
  static const platform = MethodChannel(
    'com.example.weather_app_clean_arch/battery',
  );

  Future<int> getBatteryLevel() async {
    try {
      final int batteryLevel = await platform.invokeMethod('getBatteryLevel');
      return batteryLevel;
    } on PlatformException catch (e) {
      throw "Failed to get battery level: '${e.message}'.";
    }
  }
}
