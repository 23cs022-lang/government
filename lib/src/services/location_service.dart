import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationState {
  final String? stateName;
  final bool isLoading;
  final String? error;

  LocationState({this.stateName, this.isLoading = false, this.error});

  LocationState copyWith({String? stateName, bool? isLoading, String? error}) {
    return LocationState(
      stateName: stateName ?? this.stateName,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class LocationService extends StateNotifier<LocationState> {
  LocationService() : super(LocationState());

  Future<void> fetchUserLocation() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        state = state.copyWith(isLoading: false, error: 'Location services are disabled.');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          state = state.copyWith(isLoading: false, error: 'Location permissions are denied.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        state = state.copyWith(isLoading: false, error: 'Location permissions are permanently denied.');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
        ),
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        // place.administrativeArea gives the State name in most cases.
        state = state.copyWith(isLoading: false, stateName: place.administrativeArea);
      } else {
        state = state.copyWith(isLoading: false, error: 'Could not determine location.');
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Error fetching location: ${e.toString()}');
    }
  }
}

final locationServiceProvider = StateNotifierProvider<LocationService, LocationState>((ref) {
  return LocationService();
});
