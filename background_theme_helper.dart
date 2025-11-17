import 'package:flutter/material.dart';

class BackgroundThemeHelper {
  static List<Color> getGradient(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
        return [Colors.orange.shade200, Colors.deepOrange.shade400];
      case 'clouds':
        return [Colors.grey.shade400, Colors.blueGrey.shade700];
      case 'rain':
      case 'drizzle':
        return [Colors.indigo.shade300, Colors.black87];
      case 'snow':
        return [Colors.white, Colors.lightBlue.shade100];
      case 'thunderstorm':
        return [Colors.deepPurple.shade300, Colors.black];
      default:
        return [Colors.lightBlue.shade200, Colors.lightBlue.shade900];
    }
  }
}
