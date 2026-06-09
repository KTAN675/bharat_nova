import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/location_service.dart';
import 'location_event.dart';
import 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final LocationService _locationService = LocationService();

  LocationBloc() : super(const LocationState()) {
    on<RequestLocationPermissionAndFetchCity>(_onRequestLocationPermissionAndFetchCity);
    on<RefreshLocationCity>(_onRefreshLocationCity);
  }

  Future<void> _onRequestLocationPermissionAndFetchCity(
    RequestLocationPermissionAndFetchCity event,
    Emitter<LocationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      // Request notifications permission
      final notificationPermissionGranted = await _locationService.requestNotificationPermission();
      
      // Get city name and position status
      final fetchedCity = await _locationService.requestPermissionsAndGetCity();
      final position = await _locationService.getCurrentPosition();
      final locationPermissionGranted = position != null;

      emit(state.copyWith(
        currentCity: fetchedCity,
        locationPermissionGranted: locationPermissionGranted,
        notificationPermissionGranted: notificationPermissionGranted,
        isLoading: false,
      ));
    } catch (_) {
      emit(state.copyWith(
        currentCity: 'Mumbai',
        isLoading: false,
      ));
    }
  }

  Future<void> _onRefreshLocationCity(
    RefreshLocationCity event,
    Emitter<LocationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      final position = await _locationService.getCurrentPosition();
      if (position != null) {
        final city = await _locationService.getCityFromCoordinates(
          position.latitude,
          position.longitude,
        );
        emit(state.copyWith(
          currentCity: city,
          locationPermissionGranted: true,
          isLoading: false,
        ));
      } else {
        emit(state.copyWith(
          locationPermissionGranted: false,
          isLoading: false,
        ));
      }
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }
}
