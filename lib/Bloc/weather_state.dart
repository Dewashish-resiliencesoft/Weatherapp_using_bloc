part of 'weather_bloc.dart';

sealed class Weatherstate {}

final class InitialWeatherState extends Weatherstate {
  final String message = 'InitialWeatherState';
}

final class LoadingWeatherState extends Weatherstate {}

final class LoadingLocationState extends Weatherstate {}

final class WeatherSuccessState extends Weatherstate {
  final WeatherModel weatherModel;
  final String cityName;

  WeatherSuccessState({required this.weatherModel, required this.cityName});
}

final class WeatherFailureState extends Weatherstate {
  final String message;
  WeatherFailureState({required this.message});
}

final class LocationFailureState extends Weatherstate {
  final String message;
  LocationFailureState({required this.message});
}
