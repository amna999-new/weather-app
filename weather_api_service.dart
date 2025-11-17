import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherApiService {
  static const String apiKey = 'f83896074fe52cda1c6301ec12314ae6';

  /// 🌤️ Current Weather by City
  static Future<Map<String, dynamic>?> fetchWeather(String city) async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        print('❌ Error fetching weather: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Exception fetching weather: $e');
    }
    return null;
  }

  /// 🌤️ Current Weather by Lat & Lon
  static Future<Map<String, dynamic>?> fetchWeatherByLocation(
      double lat, double lon) async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        print('❌ Error fetching location weather: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Exception fetching location weather: $e');
    }
    return null;
  }

  /// ⏰ Hourly Forecast (next 6 hours)
  static Future<List<dynamic>?> fetchHourlyForecast(String city) async {
    final url =
        'https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$apiKey';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['list'].take(6).toList();
      } else {
        print('❌ Error fetching hourly forecast: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Exception fetching hourly forecast: $e');
    }
    return null;
  }

  /// 📅 Weekly Forecast (7 days)
  static Future<List<dynamic>?> fetchWeeklyForecast(
      double lat, double lon) async {
    final url =
        'https://api.openweathermap.org/data/2.5/onecall?lat=$lat&lon=$lon&exclude=current,minutely,hourly,alerts&appid=$apiKey';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['daily'].take(7).toList();
      } else {
        print('❌ Error fetching weekly forecast: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Exception fetching weekly forecast: $e');
    }
    return null;
  }
}
