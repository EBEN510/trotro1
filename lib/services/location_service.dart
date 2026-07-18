import 'package:geolocator/geolocator.dart';

class LocationService {
  // Check and request permission
  Future<bool> checkPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location service is ON
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return false;
    }

    // Check permission status
    permission = await Geolocator.checkPermission();

    // Request permission if denied
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    // If permanently denied
    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  // Get user's current location
  Future<Position?> getCurrentLocation() async {
    bool hasPermission = await checkPermission();

    if (!hasPermission) {
      return null;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return position;
  }

  // Convert location into readable format
  Future<String> getLocationText() async {
    Position? position = await getCurrentLocation();

    if (position == null) {
      return "Location unavailable";
    }

    return "Latitude: ${position.latitude}\n"
        "Longitude: ${position.longitude}";
  }
}
