import 'package:geolocator/geolocator.dart';

class Location {
  double latitude = 16.0544;
  double longitude = 108.2022;
  bool usedFallback = false;

  Future<void> getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        usedFallback = true;
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        usedFallback = true;
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
        ),
      ).timeout(const Duration(seconds: 5));

      latitude = position.latitude;
      longitude = position.longitude;
      usedFallback = false;
    } catch (_) {
      // Fallback gracefully to Da Nang coordinates when GPS is unavailable (desktop/headless/denied).
      latitude = 16.0544;
      longitude = 108.2022;
      usedFallback = true;
    }
  }
}
