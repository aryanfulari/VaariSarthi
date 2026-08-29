import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/warkari.dart';
import '../models/dindi.dart';
import '../services/group_repository.dart';

class GroupProvider with ChangeNotifier {
  final GroupRepository _repository;
  final Uuid _uuid = const Uuid();

  Warkari? _currentUser;
  Dindi? _activeDindi;
  List<Warkari> _members = [];
  bool _isLoading = false;

  GroupProvider(this._repository) {
    _loadFromRepository();
  }

  Warkari? get currentUser => _currentUser;
  Dindi? get activeDindi => _activeDindi;
  List<Warkari> get members => _members;
  bool get isLoading => _isLoading;

  void _loadFromRepository() {
    _currentUser = _repository.getCurrentWarkari();
    _activeDindi = _repository.getActiveDindi();
    _members = _repository.getGroupMembers();
    notifyListeners();
  }

  // Register the user on their own device
  Future<void> registerUser({
    required String name,
    String? phone,
    required int age,
    required Gender gender,
    required DeviceType deviceType,
    required MedicalProfile medical,
    String? photoPath,
  }) async {
    _setLoading(true);
    final user = Warkari(
      id: _uuid.v4(),
      name: name,
      phone: phone,
      photoPath: photoPath,
      age: age,
      gender: gender,
      deviceType: deviceType,
      medical: medical,
      isLeader: false, // Will become true if they create a group
    );
    _currentUser = user;
    await _repository.saveCurrentWarkari(user);
    _setLoading(false);
  }

  // Create a new Dindi (user automatically becomes the leader)
  Future<void> createGroup({
    required String name,
    String? startPoint,
    String? endPoint,
  }) async {
    if (_currentUser == null)
      throw Exception("No registered user to create a group.");
    _setLoading(true);

    // Update current user to be a leader
    final leader = Warkari(
      id: _currentUser!.id,
      name: _currentUser!.name,
      phone: _currentUser!.phone,
      photoPath: _currentUser!.photoPath,
      age: _currentUser!.age,
      gender: _currentUser!.gender,
      deviceType: _currentUser!.deviceType,
      medical: _currentUser!.medical,
      isLeader: true,
    );
    _currentUser = leader;
    await _repository.saveCurrentWarkari(leader);

    // Create the group
    _activeDindi =
        await _repository.createGroup(name, startPoint, endPoint, leader);
    _members = [leader];

    _setLoading(false);
  }

  // Join an existing Dindi group
  Future<void> joinGroup(String dindiId) async {
    if (_currentUser == null)
      throw Exception("No registered user to join a group.");
    _setLoading(true);

    try {
      final dindi = await _repository.joinGroup(dindiId, _currentUser!);
      if (dindi != null) {
        _activeDindi = dindi;
        _members = _repository.getGroupMembers();
      }
    } catch (e) {
      _setLoading(false);
      rethrow;
    }

    _setLoading(false);
  }

  // Add a member manually (leader action)
  Future<void> addMemberManually({
    required String name,
    String? phone,
    required int age,
    required Gender gender,
    required DeviceType deviceType,
    required MedicalProfile medical,
    String? photoPath,
  }) async {
    if (_activeDindi == null)
      throw Exception("No active group to add a member to.");
    _setLoading(true);

    final newMember = Warkari(
      id: _uuid.v4(),
      name: name,
      phone: phone,
      photoPath: photoPath,
      age: age,
      gender: gender,
      deviceType: deviceType,
      medical: medical,
      isLeader: false,
    );

    try {
      await _repository.addMemberManually(newMember);
      // Reload active group & members
      _activeDindi = _repository.getActiveDindi();
      _members = _repository.getGroupMembers();
    } catch (e) {
      _setLoading(false);
      rethrow;
    }

    _setLoading(false);
  }

  // Leave / Disband the current group
  Future<void> leaveGroup() async {
    _setLoading(true);
    await _repository.clearActiveGroup();
    _activeDindi = null;
    _members = [];

    // Demote current user from leader if they were one
    if (_currentUser != null && _currentUser!.isLeader) {
      final user = Warkari(
        id: _currentUser!.id,
        name: _currentUser!.name,
        phone: _currentUser!.phone,
        photoPath: _currentUser!.photoPath,
        age: _currentUser!.age,
        gender: _currentUser!.gender,
        deviceType: _currentUser!.deviceType,
        medical: _currentUser!.medical,
        isLeader: false,
      );
      _currentUser = user;
      await _repository.saveCurrentWarkari(user);
    }

    _setLoading(false);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Dindi? lookupGroup(String dindiId) {
    return _repository.lookupGroup(dindiId);
  }

  List<Warkari> lookupGroupMembers(String dindiId) {
    return _repository.lookupGroupMembers(dindiId);
  }
}
