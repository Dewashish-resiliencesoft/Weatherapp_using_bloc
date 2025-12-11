import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:weather_app_bloc/utils/secrets.dart';

class WeatherDataProvider {
  Future<String> getCurrentWeather(String cityName) async {
    try {
      final String url =
          'https://api.openweathermap.org/data/2.5/weather?q=$cityName&units=metric&appid=${WeatherApi.apikey}';

      final response = await http.get(Uri.parse(url));

      log("Status Code: ${response.statusCode}");
      log("Response: ${response.body}");

      return response.body;
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }
}
