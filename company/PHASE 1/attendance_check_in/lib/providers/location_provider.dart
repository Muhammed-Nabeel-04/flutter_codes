import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

class LocationProvider extends ChangeNotifier {
  static const officeLatitude = 11.14;
  static const officeLogitude = 75.88;
  static const allowedRadius = 2000000000000.0;

  Position? position;
  double? distance;
  String? locationError;
  bool deniedForever = false;
  bool locating = false;

  bool get inRange => distance != null && distance! <= allowedRadius;

  Future<void> checkLocation() async {
    locating = true;
    locationError = null;
    notifyListeners();

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        locationError = 'Please turn on location services';
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied) {
        locationError = 'Location permission is needed to check in';
        return;
      }
      if (perm == LocationPermission.deniedForever) {
        deniedForever = true;
        locationError = 'Permission block. Enables it in settings';
        return;
      }
      Position pos;
      try {
        pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 10),
          ),
        );
      } catch (_) {
        final last = await Geolocator.getLastKnownPosition();
        if (last == null) {
          locationError = 'Could not get location. Try again';
          return;
        }
        pos = last;
      }

      position = pos;
      distance = Geolocator.distanceBetween(
        officeLatitude,
        officeLogitude,
        position!.latitude,
        position!.longitude,
        // 11.1405,
        // 11.1400,
        // 11.1390,
        // 11.1410,
      );
    } catch (e) {
      locationError = 'Could not get location';
    } finally {
      locating = false;
      notifyListeners();
    }
  }
}
