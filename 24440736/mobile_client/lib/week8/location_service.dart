import 'package:geolocator/geolocator.dart';

class LocationException implements Exception {
  LocationException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Wraps geolocator: permission and the position stream.  YOU COMPLETE THIS FILE (TODO 1).
class LocationService {
  /// Make sure location is switched on and the app may use it.
  Future<void> ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw LocationException(
          'Location is switched off on the emulator. Turn it on in Settings > Location.');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw LocationException('Location permission was denied.');
    }
    if (permission == LocationPermission.deniedForever) {
      throw LocationException(
          'Location permission is permanently denied. Allow it in the app settings.');
    }
  }

  /// A stream of fixes, asking for one every [intervalS] seconds.
  Stream<Position> positions(int intervalS) {
    final settings = AndroidSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 0, // no distance filter: compare intervals only
      intervalDuration: Duration(seconds: intervalS),
    );
    // The interval is only a request: the measurement panel shows what arrives.
    return Geolocator.getPositionStream(locationSettings: settings);
  }
}
