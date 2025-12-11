import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<String> getCityNameFromPosition(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        String cityName =
            placemarks[0].locality ??
            placemarks[0].subAdministrativeArea ??
            placemarks[0].administrativeArea ??
            "bilaspur";
        return cityName;
      }
      return "bilaspur";
    } catch (e) {
      throw Exception('Failed to get city name: $e');
    }
  }

  Future<String> getCurrentLocationCity() async {
    try {
      Position position = await determinePosition();
      String cityName = await getCityNameFromPosition(position);
      return cityName.toLowerCase();
    } catch (e) {
      rethrow;
    }
  }
}
