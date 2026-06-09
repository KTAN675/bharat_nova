import 'package:equatable/equatable.dart';

class LocationState extends Equatable {
  final String currentCity;
  final bool isLoading;
  final bool locationPermissionGranted;
  final bool notificationPermissionGranted;

  const LocationState({
    this.currentCity = 'Mumbai',
    this.isLoading = false,
    this.locationPermissionGranted = false,
    this.notificationPermissionGranted = false,
  });

  LocationState copyWith({
    String? currentCity,
    bool? isLoading,
    bool? locationPermissionGranted,
    bool? notificationPermissionGranted,
  }) {
    return LocationState(
      currentCity: currentCity ?? this.currentCity,
      isLoading: isLoading ?? this.isLoading,
      locationPermissionGranted: locationPermissionGranted ?? this.locationPermissionGranted,
      notificationPermissionGranted: notificationPermissionGranted ?? this.notificationPermissionGranted,
    );
  }

  @override
  List<Object?> get props => [
        currentCity,
        isLoading,
        locationPermissionGranted,
        notificationPermissionGranted,
      ];
}
