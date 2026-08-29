import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/lost_found_item.dart';
import '../utils/route_stops.dart';
import 'lost_found_repository.dart';

class LocalLostFoundRepository extends LostFoundRepository {
  static const String storageKey = 'vaarisarthi_lost_found_reports';

  SharedPreferences? _prefs;
  List<LostFoundReport> _reports = [];
  bool _initialized = false;

  LocalLostFoundRepository({SharedPreferences? preferences})
      : _prefs = preferences;

  static final List<LostFoundReport> initialSeedReports = [
    LostFoundReport(
      id: '1',
      type: ReportType.lostPerson,
      status: ReportStatus.open,
      title: 'Vithalrao Shinde, 72',
      description:
          'Wearing white kurta, black cap. Last seen near the main medical tent.',
      routeStop: RouteStop.walha,
      locationNote: 'Near Walha Medical Tent',
      approximateTime: DateTime(2026, 6, 20, 10, 0),
      createdAt: DateTime(2026, 6, 20, 10, 0),
      updatedAt: DateTime(2026, 6, 20, 10, 0),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: '72',
      gender: 'Male',
      itemCategory: null,
    ),
    LostFoundReport(
      id: '2',
      type: ReportType.foundItem,
      status: ReportStatus.open,
      title: 'Cloth Bag with Belongings',
      description:
          'Found a small saffron cloth bag containing a steel water bottle and some medicines.',
      routeStop: RouteStop.saswad,
      locationNote: 'Left at Camp 4 Desk',
      approximateTime: DateTime(2026, 6, 20, 8, 30),
      createdAt: DateTime(2026, 6, 20, 8, 30),
      updatedAt: DateTime(2026, 6, 20, 8, 30),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: null,
      gender: null,
      itemCategory: 'Bag',
    ),
    LostFoundReport(
      id: '3',
      type: ReportType.lostItem,
      status: ReportStatus.open,
      title: 'Brown Leather Wallet',
      description:
          'Lost my wallet containing ID cards and some cash somewhere during the morning walk.',
      routeStop: RouteStop.saswad,
      locationNote: 'Between Saswad and Jejuri',
      approximateTime: DateTime(2026, 6, 20, 5, 30),
      createdAt: DateTime(2026, 6, 20, 5, 30),
      updatedAt: DateTime(2026, 6, 20, 5, 30),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: null,
      gender: null,
      itemCategory: 'Wallet',
    ),
    LostFoundReport(
      id: '4',
      type: ReportType.foundPerson,
      status: ReportStatus.open,
      title: 'Unidentified elderly Warkari',
      description:
          'Elderly man resting near the water point, unable to locate his Dindi group.',
      routeStop: RouteStop.lonand,
      locationNote: 'Near Lonand water station',
      approximateTime: DateTime(2026, 6, 20, 9, 15),
      createdAt: DateTime(2026, 6, 20, 9, 15),
      updatedAt: DateTime(2026, 6, 20, 9, 15),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: '70+',
      gender: 'Male',
      itemCategory: null,
    ),
    LostFoundReport(
      id: '5',
      type: ReportType.foundPerson,
      status: ReportStatus.open,
      title: 'Unidentified young boy',
      description: 'Young boy found near temple area, wearing yellow shirt.',
      routeStop: RouteStop.walha,
      locationNote: 'Near Walha temple area',
      approximateTime: DateTime(2026, 6, 20, 11, 0),
      createdAt: DateTime(2026, 6, 20, 11, 0),
      updatedAt: DateTime(2026, 6, 20, 11, 0),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: '8-10',
      gender: 'Male',
      itemCategory: null,
    ),
    LostFoundReport(
      id: '6',
      type: ReportType.lostPerson,
      status: ReportStatus.open,
      title: 'सीता जाधव',
      description:
          'वय ६५ वर्ष, हिरवी साडी, डाव्या हातावर गोंदण आहे. फलटण मुक्कामादरम्यान संपर्क तुटला.',
      routeStop: RouteStop.phaltan,
      locationNote: 'Phaltan Mukam',
      approximateTime: DateTime(2026, 6, 20, 7, 0),
      createdAt: DateTime(2026, 6, 20, 7, 0),
      updatedAt: DateTime(2026, 6, 20, 7, 0),
      photoPath: null,
      reporterName: 'ज्ञानेश्वर जाधव',
      reporterContact: '+91 98220 12345',
      approxAgeBand: '65',
      gender: 'Female',
      itemCategory: null,
    ),
    LostFoundReport(
      id: '7',
      type: ReportType.foundPerson,
      status: ReportStatus.open,
      title: 'Unidentified woman',
      description: 'Found near Wakhri ring road, looking for Dindi No. 14.',
      routeStop: RouteStop.wakhri,
      locationNote: 'Wakhri Ring Road',
      approximateTime: DateTime(2026, 6, 20, 12, 30),
      createdAt: DateTime(2026, 6, 20, 12, 30),
      updatedAt: DateTime(2026, 6, 20, 12, 30),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: '50-60',
      gender: 'Female',
      itemCategory: null,
    ),
    LostFoundReport(
      id: '8',
      type: ReportType.lostPerson,
      status: ReportStatus.resolved,
      title: 'Missing child near Saswad',
      description: 'Child reunited with parents at Saswad police desk.',
      routeStop: RouteStop.saswad,
      locationNote: 'Saswad Police Desk',
      approximateTime: DateTime(2026, 6, 19, 14, 0),
      createdAt: DateTime(2026, 6, 19, 14, 0),
      updatedAt: DateTime(2026, 6, 19, 16, 30),
      photoPath: null,
      reporterName: null,
      reporterContact: null,
      approxAgeBand: '6-8',
      gender: 'Male',
      itemCategory: null,
    ),
  ];

  @override
  List<LostFoundReport> get cachedReports => List.unmodifiable(_reports);

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    _prefs ??= await SharedPreferences.getInstance();
    final jsonString = _prefs!.getString(storageKey);
    if (jsonString == null) {
      _reports = List.of(initialSeedReports);
      await _persist();
    } else {
      try {
        final List<dynamic> decoded = jsonDecode(jsonString) as List<dynamic>;
        _reports = decoded
            .map((item) =>
                LostFoundReport.fromJson(item as Map<String, dynamic>))
            .toList();
      } catch (e) {
        _reports = List.of(initialSeedReports);
        await _persist();
      }
    }
    _initialized = true;
  }

  Future<void> _persist() async {
    final jsonString = jsonEncode(_reports.map((r) => r.toJson()).toList());
    await _prefs!.setString(storageKey, jsonString);
  }

  @override
  Future<void> refresh() async {
    _initialized = false;
    await _ensureInitialized();
    notifyListeners();
  }

  @override
  Future<List<LostFoundReport>> getReports() async {
    await _ensureInitialized();
    notifyListeners();
    return cachedReports;
  }

  @override
  Future<LostFoundReport?> getReportById(String id) async {
    await _ensureInitialized();
    for (final report in _reports) {
      if (report.id == id) {
        return report;
      }
    }
    return null;
  }

  @override
  Future<void> addReport(LostFoundReport report) async {
    await _ensureInitialized();
    _reports.insert(0, report);
    await _persist();
    notifyListeners();
  }

  @override
  Future<void> updateReport(LostFoundReport report) async {
    await _ensureInitialized();
    final index = _reports.indexWhere((r) => r.id == report.id);
    if (index != -1) {
      _reports[index] = report;
      await _persist();
      notifyListeners();
    }
  }

  @override
  Future<void> resolveReport(String id) async {
    await _ensureInitialized();
    final index = _reports.indexWhere((r) => r.id == id);
    if (index != -1) {
      final existing = _reports[index];
      _reports[index] = existing.copyWith(
        status: ReportStatus.resolved,
        updatedAt: DateTime.now(),
      );
      await _persist();
      notifyListeners();
    }
  }
}
