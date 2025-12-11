import 'dart:convert';
import 'package:weather_app_bloc/Data/Data_Provider/weather_data_provider.dart';
import 'package:weather_app_bloc/Models/weather_model.dart';

class WeatherRepository {
  final WeatherDataProvider weatherDataProvider;
  WeatherRepository(this.weatherDataProvider);

  Future<WeatherModel> getWeather(String cityName) async {
    final data = await weatherDataProvider.getCurrentWeather(cityName);
    final weatherdata = jsonDecode(data);

    // Fix: cod is an integer, not a string
    if (weatherdata['cod'] != 200) {
      throw Exception('City not found');
    }

    // Fix: use fromMap, not fromJson
    return WeatherModel.fromMap(weatherdata);
  }
}
