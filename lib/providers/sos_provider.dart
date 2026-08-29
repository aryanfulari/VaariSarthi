import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:geolocator/geolocator.dart';
import '../models/warkari.dart';
import '../models/sos_event.dart';
import '../models/facility.dart';
import '../services/sms_service.dart';
import '../services/location_service.dart';

class SosProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  List<SosEvent> _activeSosEvents = [];
  List<Facility> _facilities = [];

  // Maps active SOS Event ID -> Nearest medical camp and police post
  final Map<String, Map<String, dynamic>> _nearestResources = {};

  // Callback when a new SMS SOS event is received, to trigger UI navigation
  Function(SosEvent)? onIncomingSosTriggered;

  SosProvider(this._prefs) {
    _loadActiveEvents();
    _loadFacilities();
    _setupSmsHook();
  }

  List<SosEvent> get activeSosEvents => _activeSosEvents;
  Map<String, Map<String, dynamic>> get nearestResources => _nearestResources;

  Future<MemberLocation?> currentOrLastKnownLocation(String memberId) {
    return LocationService(_prefs).currentOrLastKnown(memberId);
  }

  MemberLocation? lastKnownLocation(String memberId) {
    return LocationService(_prefs).lastKnown(memberId);
  }

  // Setup hook for incoming SMS
  void _setupSmsHook() {
    SmsService.onForegroundSosReceived = (eventJson) {
      try {
        final event = SosEvent.fromJson(eventJson);
        _addActiveEvent(event);
        if (onIncomingSosTriggered != null) {
          onIncomingSosTriggered!(event);
        }
      } catch (_) {}
    };
  }

  // Load facilities from JSON asset
  Future<void> _loadFacilities() async {
    try {
      final jsonStr = await rootBundle.loadString('assets/facilities.json');
      final List list = jsonDecode(jsonStr) as List;
      _facilities = list
          .map((item) => Facility.fromJson(item as Map<String, dynamic>))
          .toList();

      // Re-calculate resources if we already have events loaded
      for (final event in _activeSosEvents) {
        _calculateNearestResources(event);
      }
    } catch (_) {}
  }

  // Load active events from shared preferences
  void _loadActiveEvents() {
    final list = _prefs.getStringList('active_sos_events') ?? [];
    _activeSosEvents = list.map((item) {
      final event = SosEvent.fromJson(jsonDecode(item) as Map<String, dynamic>);
      _calculateNearestResources(event);
      return event;
    }).toList();
    notifyListeners();
  }

  // Helper to persist active events
  Future<void> _saveActiveEvents() async {
    final list = _activeSosEvents.map((e) => jsonEncode(e.toJson())).toList();
    await _prefs.setStringList('active_sos_events', list);
  }

  void _addActiveEvent(SosEvent event) {
    // Prevent duplicate entries
    _activeSosEvents.removeWhere((e) => e.id == event.id);
    _activeSosEvents.add(event);
    _calculateNearestResources(event);
    _saveActiveEvents();
    notifyListeners();
  }

  // Resolve an SOS event
  Future<void> resolveSos(String sosId) async {
    _activeSosEvents.removeWhere((e) => e.id == sosId);
    _nearestResources.remove(sosId);
    await _saveActiveEvents();
    notifyListeners();
  }

  // Trigger in-app SOS from a smartphone member
  Future<void> triggerSmartphoneSos({
    required Warkari subject,
    required Warkari? raisedBy,
    MemberLocation? location,
  }) async {
    final String eventId = 'sos-inapp-${DateTime.now().millisecondsSinceEpoch}';
    final event = SosEvent(
      id: eventId,
      subjectMemberId: subject.id,
      raisedByMemberId: raisedBy?.id,
      channel: SosChannel.inApp,
      location: location,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      isSimulated: false,
    );

    _addActiveEvent(event);
  }

  // Simulate an incoming SMS SOS (for testing / demo script)
  Future<void> simulateIncomingSos({
    required Warkari subject,
    MemberLocation? location,
  }) async {
    final String eventId =
        'sos-simulated-${DateTime.now().millisecondsSinceEpoch}';
    final event = SosEvent(
      id: eventId,
      subjectMemberId: subject.id,
      raisedByMemberId: null,
      channel: SosChannel.smsKeypad,
      location: location,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      isSimulated: true, // drives VsDemoBanner
    );

    _addActiveEvent(event);

    if (onIncomingSosTriggered != null) {
      onIncomingSosTriggered!(event);
    }
  }

  // Calculate nearest resources
  void _calculateNearestResources(SosEvent event) {
    if (_facilities.isEmpty || event.location == null) {
      return;
    }

    final double lat = event.location!.lat;
    final double lng = event.location!.lng;

    Facility? nearestMedical;
    double minMedDist = double.infinity;

    Facility? nearestPolice;
    double minPolDist = double.infinity;

    for (final facility in _facilities) {
      final double dist =
          Geolocator.distanceBetween(lat, lng, facility.lat, facility.lng);
      if (facility.type == FacilityType.medical) {
        if (dist < minMedDist) {
          minMedDist = dist;
          nearestMedical = facility;
        }
      } else if (facility.type == FacilityType.police) {
        if (dist < minPolDist) {
          minPolDist = dist;
          nearestPolice = facility;
        }
      }
    }

    if (nearestMedical != null || nearestPolice != null) {
      _nearestResources[event.id] = {
        'medical': nearestMedical,
        'medicalDistance': minMedDist,
        'police': nearestPolice,
        'policeDistance': minPolDist,
      };
    }
  }
}
