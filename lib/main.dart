import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_bloc/Bloc/weather_bloc.dart';
import 'package:weather_app_bloc/Data/Data_Provider/geolocator_provider.dart';
import 'package:weather_app_bloc/Data/Data_Provider/weather_data_provider.dart';
import 'package:weather_app_bloc/Data/Data_repository/weather_repository.dart';
import 'package:weather_app_bloc/pages/homepage.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => WeatherRepository(WeatherDataProvider()),
        ),
        RepositoryProvider(create: (context) => LocationService()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => Weatherbloc(
              context.read<WeatherRepository>(),
              context.read<LocationService>(),
            ),
          ),
        ],
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Homepage(),
        ),
      ),
    );
  }
}
