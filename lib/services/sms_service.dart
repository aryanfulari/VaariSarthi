import 'dart:convert';
import 'package:flutter/services.dart' show MethodChannel;
import 'package:another_telephony/telephony.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'notification_service.dart';

// Normalize phone number: strip +91, spaces, and leading 0
String normalizePhoneNumber(String phone) {
  String normalized = phone.replaceAll(RegExp(r'\s+'), '');
  if (normalized.startsWith('+91')) {
    normalized = normalized.substring(3);
  }
  if (normalized.startsWith('0')) {
    normalized = normalized.substring(1);
  }
  return normalized;
}

// Background message handler (Runs in separate isolate)
@pragma('vm:entry-point')
void backgroundMessageHandler(SmsMessage message) async {
  final String? sender = message.address;
  final String? body = message.body;
  if (sender == null || body == null) return;

  // 1. Verify body contains "SOS"
  final String trimmedBody = body.trim().toUpperCase();
  if (!trimmedBody.contains("SOS")) return;

  final String normalizedSender = normalizePhoneNumber(sender);

  // 2. Read members from shared_preferences
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String? warkarisJson = prefs.getString('group_members');
  if (warkarisJson == null) return;

  List<dynamic> list = [];
  try {
    list = jsonDecode(warkarisJson) as List;
  } catch (_) {
    return;
  }

  Map<String, dynamic>? matchedWarkariJson;
  for (var item in list) {
    if (item is Map<String, dynamic>) {
      final String? memberPhone = item['phone'] as String?;
      if (memberPhone != null) {
        final String normalizedMemberPhone = normalizePhoneNumber(memberPhone);
        if (normalizedMemberPhone == normalizedSender) {
          matchedWarkariJson = item;
          break;
        }
      }
    }
  }

  if (matchedWarkariJson == null) return; // Not a group member

  // 3. Load LAST KNOWN location if available
  final String? locationJson =
      prefs.getString('location_${matchedWarkariJson['id']}');
  Map<String, dynamic>? matchedLocationMap;
  if (locationJson != null) {
    try {
      matchedLocationMap = jsonDecode(locationJson) as Map<String, dynamic>;
    } catch (_) {}
  }

  // 4. Build SosEvent
  final String sosId = 'sos-${DateTime.now().millisecondsSinceEpoch}';
  final Map<String, dynamic> sosEventJson = {
    'id': sosId,
    'subjectMemberId': matchedWarkariJson['id'],
    'raisedByMemberId': null,
    'channel': 'smsKeypad',
    'location': matchedLocationMap,
    'createdAt': DateTime.now().millisecondsSinceEpoch,
    'isSimulated': false,
  };

  // 5. Persist the SosEvent to active_sos_events key
  final List<String> activeSosList =
      prefs.getStringList('active_sos_events') ?? [];
  activeSosList.add(jsonEncode(sosEventJson));
  await prefs.setStringList('active_sos_events', activeSosList);

  // Note: Standard background isolate cannot trigger Android UI navigations,
  // but it successfully writes to SharedPrefs. When the app resumes or is active,
  // the providers scan `active_sos_events` and push `/incoming-sms-sos`.
}

class SmsService {
  final Telephony _telephony = Telephony.instance;
  static const MethodChannel _fallbackChannel =
      MethodChannel('com.vaarisarthi/sms');
  static Function(Map<String, dynamic>)? onForegroundSosReceived;
  static final Map<String, DateTime> _recentMessages = {};

  // Initialize the listener
  Future<void> init() async {
    final permissionsGranted = await _telephony.requestPhoneAndSmsPermissions;
    if (permissionsGranted == true) {
      _telephony.listenIncomingSms(
        onNewMessage: (SmsMessage m) => _handleForegroundMessage(m),
        onBackgroundMessage: backgroundMessageHandler,
        listenInBackground: true,
      );
    }

    // Set up fallback MethodChannel listener
    _fallbackChannel.setMethodCallHandler((call) async {
      if (call.method == "onSmsReceived") {
        final Map<dynamic, dynamic> args =
            call.arguments as Map<dynamic, dynamic>;
        final String? sender = args['sender'] as String?;
        final String? body = args['body'] as String?;
        if (sender != null && body != null) {
          processIncomingSms(sender, body);
        }
      }
      return null;
    });
  }

  // Common processing method for foreground/fallback
  void processIncomingSms(String sender, String body) async {
    final String trimmedBody = body.trim().toUpperCase();
    if (!trimmedBody.contains("SOS")) return;

    final messageKey = '${normalizePhoneNumber(sender)}:$trimmedBody';
    final previous = _recentMessages[messageKey];
    if (previous != null && DateTime.now().difference(previous).inSeconds < 5)
      return;
    _recentMessages[messageKey] = DateTime.now();

    final String normalizedSender = normalizePhoneNumber(sender);

    // Read members from shared_preferences
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? warkarisJson = prefs.getString('group_members');
    if (warkarisJson == null) return;

    List<dynamic> list = [];
    try {
      list = jsonDecode(warkarisJson) as List;
    } catch (_) {
      return;
    }

    Map<String, dynamic>? matchedWarkariJson;
    for (var item in list) {
      if (item is Map<String, dynamic>) {
        final String? memberPhone = item['phone'] as String?;
        if (memberPhone != null) {
          final String normalizedMemberPhone =
              normalizePhoneNumber(memberPhone);
          if (normalizedMemberPhone == normalizedSender) {
            matchedWarkariJson = item;
            break;
          }
        }
      }
    }

    if (matchedWarkariJson == null) return;

    // Load location
    final String? locationJson =
        prefs.getString('location_${matchedWarkariJson['id']}');
    Map<String, dynamic>? matchedLocationMap;
    if (locationJson != null) {
      try {
        matchedLocationMap = jsonDecode(locationJson) as Map<String, dynamic>;
      } catch (_) {}
    }

    // Build event
    final String sosId = 'sos-${DateTime.now().millisecondsSinceEpoch}';
    final Map<String, dynamic> sosEventJson = {
      'id': sosId,
      'subjectMemberId': matchedWarkariJson['id'],
      'raisedByMemberId': null,
      'channel': 'smsKeypad',
      'location': matchedLocationMap,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
      'isSimulated': false,
    };

    // Save event
    final List<String> activeSosList =
        prefs.getStringList('active_sos_events') ?? [];
    activeSosList.add(jsonEncode(sosEventJson));
    await prefs.setStringList('active_sos_events', activeSosList);

    // Call callback to alert active UI immediately
    if (onForegroundSosReceived != null) {
      onForegroundSosReceived!(sosEventJson);
    }
    await NotificationService.showIncomingSos(
      (matchedWarkariJson['name'] as String?) ?? 'a group member',
    );
  }

  // Foreground message handler
  void _handleForegroundMessage(SmsMessage message) {
    if (message.address != null && message.body != null) {
      processIncomingSms(message.address!, message.body!);
    }
  }

  // Helper method to send a reply SMS if needed
  Future<void> sendSms(String phone, String message) async {
    final permissionsGranted = await _telephony.requestPhoneAndSmsPermissions;
    if (permissionsGranted == true) {
      await _telephony.sendSms(
        to: phone,
        message: message,
      );
    }
  }
}
