import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_bloc/Bloc/weather_bloc.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch weather from current location on app start
    context.read<Weatherbloc>().add(WeatherFetchedFromCurrentLocation());
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Weather App",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () {
              context.read<Weatherbloc>().add(
                WeatherFetchedFromCurrentLocation(),
              );
            },
            tooltip: 'Get Current Location Weather',
          ),
        ],
      ),

      body: BlocConsumer<Weatherbloc, Weatherstate>(
        listener: (context, state) {
          if (state is WeatherFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is LocationFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.orange,
                action: SnackBarAction(
                  label: 'Use Bilaspur',
                  textColor: Colors.white,
                  onPressed: () {
                    cityController.text = 'bilaspur';
                    context.read<Weatherbloc>().add(
                      WeatherFetched(cityName: 'bilaspur'),
                    );
                  },
                ),
              ),
            );
          } else if (state is WeatherSuccessState) {
            // Update the text controller with the fetched city name
            cityController.text = state.cityName;

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
                content: Text(
                  "Weather in ${state.cityName} fetched successfully",
                ),
              ),
            );
          }
        },

        builder: (context, state) {
          if (state is LoadingLocationState) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 15),
                  Text('Getting your location...'),
                ],
              ),
            );
          }

          if (state is LoadingWeatherState) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 15),
                  Text('Fetching weather data...'),
                ],
              ),
            );
          }

          if (state is WeatherSuccessState) {
            final weather = state.weatherModel;

            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Weather Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.blueAccent),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Weather in ${state.cityName}",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),

                        Text(
                          "Temperature: ${weather.currenttemp}°C",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          "Sky: ${weather.currentsky}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          "Pressure: ${weather.currentpressure}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          "Humidity: ${weather.currenthumidity}%",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          "Wind Speed: ${weather.currentwindspeed}",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Input Box & Button
                  _buildSearchArea(context),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: _buildSearchArea(context),
          );
        },
      ),
    );
  }

  /// Reusable Search Box + Button UI
  Widget _buildSearchArea(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: cityController,
          decoration: InputDecoration(
            hintText: "Enter city name",
            contentPadding: const EdgeInsets.symmetric(horizontal: 15),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: () {
                context.read<Weatherbloc>().add(
                  WeatherFetchedFromCurrentLocation(),
                );
              },
              tooltip: 'Use Current Location',
            ),
          ),
        ),

        const SizedBox(height: 15),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              final city = cityController.text.trim().toLowerCase();
              if (city.isNotEmpty) {
                context.read<Weatherbloc>().add(WeatherFetched(cityName: city));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter a city name'),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Fetch Weather",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
