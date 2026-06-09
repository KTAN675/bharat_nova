import 'dart:developer' as developer;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  // Request notifications permission on app launch
  Future<bool> requestNotificationPermission() async {
    try {
      PermissionStatus status = await Permission.notification.request();
      developer.log('Notification permission status: $status');
      return status.isGranted;
    } catch (e) {
      developer.log('Error requesting notification permission: $e');
      return false;
    }
  }

  // Request location permission and fetch current position
  Future<Position?> getCurrentPosition() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        developer.log('Location services are disabled.');
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          developer.log('Location permissions are denied.');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        developer.log('Location permissions are permanently denied.');
        return null;
      }

      // Fetch current position with a timeout, falling back to last known position
      try {
        return await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
          ),
        ).timeout(const Duration(seconds: 5));
      } catch (e) {
        developer.log('Timeout fetching current position, trying last known position: $e');
        return await Geolocator.getLastKnownPosition();
      }
    } catch (e) {
      developer.log('Error getting current position: $e');
      return null;
    }
  }

  // Reverse geocode latitude and longitude to a city name
  Future<String> getCityFromCoordinates(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        // Try different location fields, favoring city/locality
        String? city = place.locality ?? 
                       place.subAdministrativeArea ?? 
                       place.administrativeArea ?? 
                       place.name;
        if (city != null && city.isNotEmpty) {
          return city;
        }
      }
      return 'Mumbai';
    } catch (e) {
      developer.log('Error in reverse geocoding: $e');
      return 'Mumbai';
    }
  }

  // Request all permissions and get the current city name
  Future<String> requestPermissionsAndGetCity() async {
    // Request notification permission in parallel
    requestNotificationPermission();

    Position? position = await getCurrentPosition();
    if (position != null) {
      return await getCityFromCoordinates(position.latitude, position.longitude);
    }
    return 'Mumbai'; // Default fallback
  }
}
