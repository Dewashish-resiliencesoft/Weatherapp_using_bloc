import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:weather_app_bloc/Data/Data_Provider/geolocator_provider.dart';
import 'package:weather_app_bloc/Data/Data_repository/weather_repository.dart';
import 'package:weather_app_bloc/Models/weather_model.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class Weatherbloc extends Bloc<Weatherevent, Weatherstate> {
  final WeatherRepository weatherRepository;
  final LocationService locationService;

  Weatherbloc(this.weatherRepository, this.locationService)
    : super(InitialWeatherState()) {
    on<WeatherFetched>(_getCurrentWeather);
    on<WeatherFetchedFromCurrentLocation>(_getWeatherFromCurrentLocation);
  }

  Future<void> _getCurrentWeather(
    WeatherFetched event,
    Emitter<Weatherstate> emit,
  ) async {
    emit(LoadingWeatherState());

    try {
      final weather = await weatherRepository.getWeather(event.cityName);
      emit(
        WeatherSuccessState(weatherModel: weather, cityName: event.cityName),
      );
    } catch (e) {
      emit(WeatherFailureState(message: e.toString()));
    }
  }

  Future<void> _getWeatherFromCurrentLocation(
    WeatherFetchedFromCurrentLocation event,
    Emitter<Weatherstate> emit,
  ) async {
    emit(LoadingLocationState());

    try {
      // Get current location city name
      String cityName = await locationService.getCurrentLocationCity();

      // Fetch weather for this city
      emit(LoadingWeatherState());
      final weather = await weatherRepository.getWeather(cityName);

      emit(WeatherSuccessState(weatherModel: weather, cityName: cityName));
    } catch (e) {
      if (e.toString().contains('Location services are disabled')) {
        emit(
          LocationFailureState(
            message: 'Location services are disabled. Please enable them.',
          ),
        );
      } else if (e.toString().contains('permissions are denied')) {
        emit(
          LocationFailureState(
            message: 'Location permission denied. Using default city.',
          ),
        );
      } else if (e.toString().contains('permanently denied')) {
        emit(
          LocationFailureState(
            message:
                'Location permission permanently denied. Using default city.',
          ),
        );
      } else {
        emit(WeatherFailureState(message: e.toString()));
      }
    }
  }
}
