import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/report.dart';
import '../models/warkari.dart';
import '../services/match_service.dart';
import '../services/notification_service.dart';

class ReportProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  static const String _storageKey = 'lost_found_reports';
  
  List<LostFoundReport> _reports = [];
  List<MatchCandidate> _lastMatchCandidates = [];

  ReportProvider(this._prefs) {
    _loadReports();
  }

  List<LostFoundReport> get allReports => _reports;
  
  // Public feed contains only LOST items or LOST persons that are NOT routed directly to a group
  List<LostFoundReport> get publicReports {
    return _reports.where((r) => 
      !r.isResolved && 
      r.kind != ReportKind.foundItem && 
      !r.isRoutedToGroup
    ).toList();
  }

  List<MatchCandidate> get lastMatchCandidates => _lastMatchCandidates;

  void _loadReports() {
    final String? data = _prefs.getString(_storageKey);
    if (data != null) {
      try {
        final List<dynamic> list = jsonDecode(data);
        _reports = list.map((item) => LostFoundReport.fromJson(item)).toList();
      } catch (_) {
        _reports = [];
      }
    } else {
      _reports = _seedInitialReports();
      _saveReports();
    }
  }

  Future<void> _saveReports() async {
    final List<Map<String, dynamic>> list = _reports.map((r) => r.toJson()).toList();
    await _prefs.setString(_storageKey, jsonEncode(list));
  }

  // Add a new report, running matching & routing logic
  Future<void> addReport(LostFoundReport report, List<Warkari> groupMembers, String? dindiId) async {
    _lastMatchCandidates = [];
    
    // 1. Lost Person Routing: Check if it matches any registered group member
    LostFoundReport finalReport = report;
    if (report.kind == ReportKind.lostPerson && dindiId != null && groupMembers.isNotEmpty) {
      final Warkari? matchedMember = MatchService.findMatchingGroupMember(report, groupMembers);
      if (matchedMember != null) {
        // Route directly to this group, bypassing public feed
        finalReport = LostFoundReport(
          id: report.id,
          kind: report.kind,
          title: report.title,
          description: report.description,
          photoPath: report.photoPath,
          lat: report.lat,
          lng: report.lng,
          occurredAt: report.occurredAt,
          reporterId: report.reporterId,
          isResolved: report.isResolved,
          isRoutedToGroup: true,
          routedGroupId: dindiId,
        );

        // Notify the group leader/members
        await NotificationService.showIncomingSos(
          'Safety Alert: Lost pilgrim ${matchedMember.name} matches a report!'
        );
      }
    }

    _reports.add(finalReport);
    await _saveReports();

    // 2. Matching Engine: If it's a found item, evaluate against all public lost reports
    if (finalReport.kind == ReportKind.foundItem) {
      final List<MatchCandidate> matches = [];
      for (final otherReport in _reports) {
        if (otherReport.kind == ReportKind.lostItem || otherReport.kind == ReportKind.lostPerson) {
          final candidate = MatchService.evaluateMatch(otherReport, finalReport);
          if (candidate != null) {
            matches.add(candidate);
          }
        }
      }
      // Sort matches descending by score
      matches.sort((a, b) => b.score.compareTo(a.score));
      _lastMatchCandidates = matches;
    }

    notifyListeners();
  }

  // Resolve a report (mark as resolved)
  Future<void> resolveReport(String reportId) async {
    final int idx = _reports.indexWhere((r) => r.id == reportId);
    if (idx != -1) {
      final r = _reports[idx];
      _reports[idx] = LostFoundReport(
        id: r.id,
        kind: r.kind,
        title: r.title,
        description: r.description,
        photoPath: r.photoPath,
        lat: r.lat,
        lng: r.lng,
        occurredAt: r.occurredAt,
        reporterId: r.reporterId,
        isResolved: true,
        isRoutedToGroup: r.isRoutedToGroup,
        routedGroupId: r.routedGroupId,
      );
      await _saveReports();
      notifyListeners();
    }
  }

  // Helper to find a report by ID
  LostFoundReport? getReportById(String id) {
    try {
      return _reports.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  // Seed some initial lost reports for the demo feed
  List<LostFoundReport> _seedInitialReports() {
    return [
      LostFoundReport(
        id: 'seed-lost-1',
        kind: ReportKind.lostItem,
        title: 'Black leather wallet',
        description: 'Contains Aadhaar card, some cash, and red stitching on the border. Lost near Saswad halt.',
        reporterId: 'user-seed-1',
        isResolved: false,
        lat: 18.3444,
        lng: 74.0305,
        occurredAt: DateTime.now().millisecondsSinceEpoch - 4 * 60 * 60 * 1000,
      ),
      LostFoundReport(
        id: 'seed-lost-2',
        kind: ReportKind.lostItem,
        title: 'Silver water bottle',
        description: 'Stainless steel bottle with a blue sticker of Lord Vitthal. Lost during afternoon walk.',
        reporterId: 'user-seed-2',
        isResolved: false,
        lat: 18.2789,
        lng: 74.1611,
        occurredAt: DateTime.now().millisecondsSinceEpoch - 12 * 60 * 60 * 1000,
      ),
      LostFoundReport(
        id: 'seed-lost-3',
        kind: ReportKind.lostPerson,
        title: 'Ramesh Shinde (Age 68)',
        description: 'Wearing white dhoti, saffron topi, and carrying a wooden stick. Speaks Marathi only. Missing since morning.',
        reporterId: 'user-seed-3',
        isResolved: false,
        lat: 18.1722,
        lng: 74.2256,
        occurredAt: DateTime.now().millisecondsSinceEpoch - 2 * 60 * 60 * 1000,
      ),
    ];
  }
}
