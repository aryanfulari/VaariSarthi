import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/warkari.dart';
import '../models/sos_event.dart';
import '../services/location_service.dart';

class LocationProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  late final LocationService _locationService;
  
  Position? _currentPosition;
  StreamSubscription<Position>? _positionSubscription;

  // Track status history for each member to debounce alerts
  final Map<String, List<ZoneStatus>> _statusHistory = {};
  
  // Track members currently flagged as out of zone
  final List<String> _outOfZoneAlerts = [];

  LocationProvider(this._prefs) {
    _locationService = LocationService(_prefs);
  }

  Position? get currentPosition => _currentPosition;
  List<String> get outOfZoneAlerts => _outOfZoneAlerts;

  // Get zone status of a member
  ZoneStatus getMemberZoneStatus(Warkari member, Warkari? leader) {
    if (member.isLeader || leader == null) return ZoneStatus.within;
    
    final leaderLoc = _locationService.lastKnown(leader.id);
    if (leaderLoc == null) return ZoneStatus.unknown;
    
    final memberLoc = _locationService.lastKnown(member.id);
    return zoneStatusFor(memberLoc, leaderLoc);
  }

  // Get distance in meters
  double? getMemberDistance(Warkari member, Warkari? leader) {
    if (member.isLeader || leader == null) return 0.0;
    
    final leaderLoc = _locationService.lastKnown(leader.id);
    if (leaderLoc == null) return null;
    
    final memberLoc = _locationService.lastKnown(member.id);
    if (memberLoc == null) return null;
    
    return Geolocator.distanceBetween(
      leaderLoc.lat,
      leaderLoc.lng,
      memberLoc.lat,
      memberLoc.lng,
    );
  }

  // Canonical zone function
  ZoneStatus zoneStatusFor(MemberLocation? m, MemberLocation leader) {
    if (m == null || m.source != LocationSource.liveGps) return ZoneStatus.unknown;
    if (DateTime.now().millisecondsSinceEpoch - m.updatedAt > 5 * 60 * 1000) {
      return ZoneStatus.unknown;
    }
    final d = Geolocator.distanceBetween(leader.lat, leader.lng, m.lat, m.lng);
    return d <= 500 ? ZoneStatus.within : ZoneStatus.outside;
  }

  // Initialize tracking stream
  Future<void> startTracking(Warkari currentUser, Warkari? leader, List<Warkari> members) async {
    await stopTracking();

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      return;
    }

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    // Get initial position
    try {
      final pos = await Geolocator.getCurrentPosition();
      _currentPosition = pos;
      await _processNewPosition(pos, currentUser, leader, members);
    } catch (_) {}

    _positionSubscription = Geolocator.getPositionStream(locationSettings: settings).listen(
      (pos) async {
        _currentPosition = pos;
        await _processNewPosition(pos, currentUser, leader, members);
      },
    );
  }

  // Process a new position and run zone checks
  Future<void> _processNewPosition(Position pos, Warkari currentUser, Warkari? leader, List<Warkari> members) async {
    final myLoc = MemberLocation(
      memberId: currentUser.id,
      lat: pos.latitude,
      lng: pos.longitude,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
      source: LocationSource.liveGps,
    );
    await _locationService.save(myLoc);

    // If current user is the leader, initialize and check locations of other members
    if (currentUser.isLeader) {
      await _initializeDemoLocationsIfNeeded(pos, members);
      _checkMemberZones(myLoc, members);
    } else if (leader != null) {
      // If current user is a member, check their own status relative to leader
      final leaderLoc = _locationService.lastKnown(leader.id);
      if (leaderLoc != null) {
        _checkMemberZones(leaderLoc, [currentUser]);
      }
    }

    notifyListeners();
  }

  // Initialize demo coordinates close to the leader so GPX route playback works
  Future<void> _initializeDemoLocationsIfNeeded(Position leaderPos, List<Warkari> members) async {
    for (final member in members) {
      if (member.isLeader) continue;
      if (member.deviceType != DeviceType.smartphone) continue;

      // Seed initial location if not present
      final existingLoc = _locationService.lastKnown(member.id);
      if (existingLoc == null) {
        // Place member ~120m away from leader (within 500m zone)
        final loc = MemberLocation(
          memberId: member.id,
          lat: leaderPos.latitude + 0.0008,
          lng: leaderPos.longitude + 0.0008,
          updatedAt: DateTime.now().millisecondsSinceEpoch,
          source: LocationSource.liveGps,
        );
        await _locationService.save(loc);
      }
    }
  }

  // Check zones of all members relative to leader
  void _checkMemberZones(MemberLocation leaderLoc, List<Warkari> members) {
    bool changed = false;

    for (final member in members) {
      if (member.isLeader) continue;

      final mLoc = _locationService.lastKnown(member.id);
      final newStatus = zoneStatusFor(mLoc, leaderLoc);

      final history = _statusHistory[member.id] ?? [];
      history.add(newStatus);
      if (history.length > 2) {
        history.removeAt(0);
      }
      _statusHistory[member.id] = history;

      final bool isFlaggedOutside = _outOfZoneAlerts.contains(member.id);

      // Require two consecutive outside statuses to trigger
      if (history.length == 2 && history[0] == ZoneStatus.outside && history[1] == ZoneStatus.outside) {
        if (!isFlaggedOutside) {
          _outOfZoneAlerts.add(member.id);
          changed = true;
        }
      } else if (newStatus == ZoneStatus.within) {
        if (isFlaggedOutside) {
          _outOfZoneAlerts.remove(member.id);
          changed = true;
        }
      }
    }

    if (changed) {
      notifyListeners();
    }
  }

  Future<void> stopTracking() async {
    if (_positionSubscription != null) {
      await _positionSubscription!.cancel();
      _positionSubscription = null;
    }
  }

  @override
  void dispose() {
    stopTracking();
    super.dispose();
  }
}
