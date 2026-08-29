import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/warkari.dart';
import '../models/dindi.dart';

class GroupRepository {
  static const String _keyCurrentWarkari = 'current_warkari';
  static const String _keyActiveDindi = 'active_dindi';
  static const String _keyGroupMembers = 'group_members';
  static const String _keyAllLocalGroups =
      'all_local_groups'; // For demo simulation of multiple groups

  final SharedPreferences _prefs;

  GroupRepository(this._prefs);

  // Get current user's profile
  Warkari? getCurrentWarkari() {
    final jsonStr = _prefs.getString(_keyCurrentWarkari);
    if (jsonStr == null) return null;
    try {
      return Warkari.fromJson(jsonDecode(jsonStr) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  // Save current user's profile
  Future<void> saveCurrentWarkari(Warkari warkari) async {
    await _prefs.setString(_keyCurrentWarkari, jsonEncode(warkari.toJson()));
  }

  // Get the active group (Dindi)
  Dindi? getActiveDindi() {
    final jsonStr = _prefs.getString(_keyActiveDindi);
    if (jsonStr == null) return null;
    try {
      return Dindi.fromJson(jsonDecode(jsonStr) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  // Get all members in the current active group
  List<Warkari> getGroupMembers() {
    final jsonStr = _prefs.getString(_keyGroupMembers);
    if (jsonStr == null) return [];
    try {
      final list = jsonDecode(jsonStr) as List;
      return list
          .map((item) => Warkari.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  // Save active group and members
  Future<void> saveActiveGroup(Dindi dindi, List<Warkari> members) async {
    await _prefs.setString(_keyActiveDindi, jsonEncode(dindi.toJson()));
    await _prefs.setString(
        _keyGroupMembers, jsonEncode(members.map((m) => m.toJson()).toList()));

    // Also update this group in the global mock registry of groups
    await _saveGroupToRegistry(dindi, members);
  }

  // Clear current active group (e.g. leave/disband)
  Future<void> clearActiveGroup() async {
    await _prefs.remove(_keyActiveDindi);
    await _prefs.remove(_keyGroupMembers);
  }

  // Create a new Dindi group
  Future<Dindi> createGroup(
      String name, String? startPoint, String? endPoint, Warkari leader) async {
    final dindiId = _generateDindiId();
    final dindi = Dindi(
      id: dindiId,
      name: name,
      leaderId: leader.id,
      maxSize: 10,
      memberIds: [leader.id],
      startPoint: startPoint,
      endPoint: endPoint,
    );

    // Save active group with leader as the only member
    await saveActiveGroup(dindi, [leader]);
    return dindi;
  }

  // Join group by 4-digit ID
  Future<Dindi?> joinGroup(String dindiId, Warkari warkari) async {
    // 1. Look up the group in our local simulation registry
    var dindi = _lookupGroupInRegistry(dindiId);
    if (dindi == null) {
      // Auto-seed a mock group for the demo
      dindi = Dindi(
        id: dindiId,
        name: "Mauli Dindi $dindiId",
        leaderId: "leader-mock-id",
        leaderName: "Vitthal Rao",
        maxSize: 10,
        memberIds: ["leader-mock-id"],
        startPoint: "Alandi",
        endPoint: "Pandharpur",
      );
      final mockLeader = Warkari(
        id: "leader-mock-id",
        name: "Vitthal Rao",
        age: 58,
        gender: Gender.male,
        deviceType: DeviceType.smartphone,
        isLeader: true,
        medical: MedicalProfile(
          bloodGroup: "O+",
          hasConditions: false,
          emergencyContact: "9823012345",
        ),
      );
      await _saveGroupToRegistry(dindi, [mockLeader]);
    }

    if (dindi.memberIds.length >= dindi.maxSize) {
      throw Exception("Dindi is already full (max 10 members).");
    }

    if (dindi.memberIds.contains(warkari.id)) {
      // Already a member
      return dindi;
    }

    // Add warkari to group
    final updatedMemberIds = List<String>.from(dindi.memberIds)
      ..add(warkari.id);
    final updatedDindi = Dindi(
      id: dindi.id,
      name: dindi.name,
      leaderId: dindi.leaderId,
      maxSize: dindi.maxSize,
      memberIds: updatedMemberIds,
      startPoint: dindi.startPoint,
      endPoint: dindi.endPoint,
    );

    final existingMembers = _lookupMembersInRegistry(dindiId);
    final updatedMembers = List<Warkari>.from(existingMembers);
    if (!updatedMembers.any((member) => member.id == warkari.id)) {
      updatedMembers.add(warkari);
    }

    await saveActiveGroup(updatedDindi, updatedMembers);
    return updatedDindi;
  }

  // Add a member manually (e.g. leader adding a keypad warkari)
  Future<void> addMemberManually(Warkari newMember) async {
    final activeDindi = getActiveDindi();
    if (activeDindi == null) {
      throw Exception("No active Dindi to add member to.");
    }

    final members = getGroupMembers();
    if (members.length >= activeDindi.maxSize) {
      throw Exception(
          "Cannot add member. Group has reached the maximum cap of 10.");
    }
    if (members.any((member) =>
        member.phone != null &&
        newMember.phone != null &&
        member.phone == newMember.phone)) {
      throw Exception('A member with this phone number already exists.');
    }

    // Add member
    final updatedMemberIds = List<String>.from(activeDindi.memberIds)
      ..add(newMember.id);
    final updatedDindi = Dindi(
      id: activeDindi.id,
      name: activeDindi.name,
      leaderId: activeDindi.leaderId,
      maxSize: activeDindi.maxSize,
      memberIds: updatedMemberIds,
      startPoint: activeDindi.startPoint,
      endPoint: activeDindi.endPoint,
    );

    final updatedMembers = List<Warkari>.from(members)..add(newMember);
    await saveActiveGroup(updatedDindi, updatedMembers);
  }

  // Helper: Generate 4-digit numeric ID
  String _generateDindiId() {
    final rng = Random();
    String id;
    do {
      id = (rng.nextInt(9000) + 1000)
          .toString(); // Generates between 1000 and 9999
    } while (_dindiIdExistsInRegistry(id));
    return id;
  }

  bool _dindiIdExistsInRegistry(String id) {
    return _lookupGroupInRegistry(id) != null;
  }

  // Registry helpers for simulating multi-user data on a single device's shared_preferences
  Dindi? _lookupGroupInRegistry(String dindiId) {
    final registryStr = _prefs.getString(_keyAllLocalGroups);
    if (registryStr == null) return null;
    try {
      final Map<String, dynamic> registry =
          jsonDecode(registryStr) as Map<String, dynamic>;
      if (registry.containsKey(dindiId)) {
        final rawRecord = Map<String, dynamic>.from(registry[dindiId] as Map);
        final rawDindi =
            rawRecord['dindi'] is Map ? rawRecord['dindi'] as Map : rawRecord;
        return Dindi.fromJson(Map<String, dynamic>.from(rawDindi));
      }
    } catch (_) {}
    return null;
  }

  List<Warkari> _lookupMembersInRegistry(String dindiId) {
    final registryStr = _prefs.getString(_keyAllLocalGroups);
    if (registryStr == null) return [];
    try {
      final registry = jsonDecode(registryStr) as Map<String, dynamic>;
      final record = registry[dindiId];
      if (record is Map && record['members'] is List) {
        return (record['members'] as List)
            .map((item) =>
                Warkari.fromJson(Map<String, dynamic>.from(item as Map)))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> _saveGroupToRegistry(Dindi dindi, List<Warkari> members) async {
    final registryStr = _prefs.getString(_keyAllLocalGroups) ?? '{}';
    try {
      final Map<String, dynamic> registry =
          jsonDecode(registryStr) as Map<String, dynamic>;
      registry[dindi.id] = {
        'dindi': dindi.toJson(),
        'members': members.map((member) => member.toJson()).toList(),
      };
      await _prefs.setString(_keyAllLocalGroups, jsonEncode(registry));
    } catch (_) {}
  }

  Dindi? lookupGroup(String dindiId) {
    var dindi = _lookupGroupInRegistry(dindiId);
    if (dindi == null && dindiId.length == 4) {
      dindi = Dindi(
        id: dindiId,
        name: "Mauli Dindi $dindiId",
        leaderId: "leader-mock-id",
        leaderName: "Vitthal Rao",
        maxSize: 10,
        memberIds: ["leader-mock-id"],
        startPoint: "Alandi",
        endPoint: "Pandharpur",
      );
    }
    return dindi;
  }

  List<Warkari> lookupGroupMembers(String dindiId) {
    return _lookupMembersInRegistry(dindiId);
  }
}
