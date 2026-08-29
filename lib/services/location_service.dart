import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/sos_event.dart';

class LocationService {
  LocationService(this._prefs);

  final SharedPreferences _prefs;

  Future<MemberLocation?> currentOrLastKnown(String memberId) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever &&
        await Geolocator.isLocationServiceEnabled()) {
      try {
        final position = await Geolocator.getCurrentPosition();
        final location = MemberLocation(
          memberId: memberId,
          lat: position.latitude,
          lng: position.longitude,
          updatedAt: DateTime.now().millisecondsSinceEpoch,
          source: LocationSource.liveGps,
        );
        await save(location);
        return location;
      } catch (_) {}
    }
    return lastKnown(memberId);
  }

  MemberLocation? lastKnown(String memberId) {
    final raw = _prefs.getString('location_$memberId');
    if (raw == null) return null;
    try {
      return MemberLocation.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(MemberLocation location) => _prefs.setString(
        'location_${location.memberId}',
        jsonEncode(location.toJson()),
      );
}
