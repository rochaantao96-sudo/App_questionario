import 'package:geolocator/geolocator.dart';

class GpsService {
  Future<Position> capture() async {
    await Geolocator.requestPermission();
    return Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }
}
