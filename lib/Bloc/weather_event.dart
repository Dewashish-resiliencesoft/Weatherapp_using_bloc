part of 'weather_bloc.dart';

@immutable
sealed class Weatherevent {}

class WeatherFetched extends Weatherevent {
  final String cityName;

  WeatherFetched({required this.cityName});
}

class WeatherFetchedFromCurrentLocation extends Weatherevent {}
