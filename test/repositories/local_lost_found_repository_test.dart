import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/models/lost_found_item.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/utils/route_stops.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocalLostFoundRepository Tests', () {
    test('Seeds initial reports when storage is empty', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repository = LocalLostFoundRepository(preferences: prefs);

      final reports = await repository.getReports();
      expect(reports.length, equals(8));
      expect(repository.cachedReports.length, equals(8));

      // Verify seed reports content
      expect(reports.any((r) => r.title == 'Vithalrao Shinde, 72'), isTrue);
      expect(
          reports.any((r) => r.title == 'Cloth Bag with Belongings'), isTrue);
      expect(reports.any((r) => r.title == 'Brown Leather Wallet'), isTrue);
      expect(
          reports.any((r) =>
              r.title == 'Unidentified elderly Warkari' &&
              r.routeStop == RouteStop.lonand),
          isTrue);
      expect(
          reports.any((r) =>
              r.title == 'Unidentified young boy' &&
              r.routeStop == RouteStop.walha),
          isTrue);
      expect(
          reports.any(
              (r) => r.title == 'सीता जाधव' && r.routeStop == RouteStop.phaltan),
          isTrue);
      expect(
          reports.any((r) =>
              r.title == 'Unidentified woman' &&
              r.routeStop == RouteStop.wakhri),
          isTrue);
      expect(
          reports.any((r) =>
              r.title == 'Missing child near Saswad' &&
              r.status == ReportStatus.resolved),
          isTrue);

      // Verify data is persisted in SharedPreferences
      final storedJson = prefs.getString(LocalLostFoundRepository.storageKey);
      expect(storedJson, isNotNull);
      final decoded = jsonDecode(storedJson!) as List<dynamic>;
      expect(decoded.length, equals(8));
    });

    test('cachedReports and refresh() work as expected', () async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();

      expect(repository.cachedReports, isEmpty);

      var notifyCount = 0;
      repository.addListener(() => notifyCount++);

      await repository.refresh();
      expect(repository.cachedReports.length, equals(8));
      expect(notifyCount, equals(1));
    });

    test('Does not seed when storage already has reports', () async {
      final existingReport = LostFoundReport(
        id: 'custom-1',
        type: ReportType.lostItem,
        status: ReportStatus.open,
        title: 'Existing Custom Report',
        description: 'Should not be overwritten',
        routeStop: RouteStop.pune,
        approximateTime: DateTime(2026, 6, 20),
        createdAt: DateTime(2026, 6, 20),
        updatedAt: DateTime(2026, 6, 20),
      );

      final initialJson = jsonEncode([existingReport.toJson()]);
      SharedPreferences.setMockInitialValues({
        LocalLostFoundRepository.storageKey: initialJson,
      });

      final prefs = await SharedPreferences.getInstance();
      final repository = LocalLostFoundRepository(preferences: prefs);

      final reports = await repository.getReports();
      expect(reports.length, equals(1));
      expect(reports.first.id, equals('custom-1'));
      expect(reports.first.title, equals('Existing Custom Report'));
    });

    test('getReportById returns matching report or null', () async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();

      final report = await repository.getReportById('1');
      expect(report, isNotNull);
      expect(report!.title, equals('Vithalrao Shinde, 72'));

      final nonExistent = await repository.getReportById('non-existent-id');
      expect(nonExistent, isNull);
    });

    test('addReport prepends report, persists and notifies listeners',
        () async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();

      var notifyCount = 0;
      repository.addListener(() {
        notifyCount++;
      });

      final newReport = LostFoundReport(
        id: 'new-report-1',
        type: ReportType.lostItem,
        status: ReportStatus.open,
        title: 'Silver Water Bottle',
        description: 'Lost at Jejuri rest camp',
        routeStop: RouteStop.jejuri,
        approximateTime: DateTime(2026, 6, 20, 14, 0),
        createdAt: DateTime(2026, 6, 20, 14, 0),
        updatedAt: DateTime(2026, 6, 20, 14, 0),
      );

      await repository.addReport(newReport);

      expect(notifyCount, equals(1));

      final reports = await repository.getReports();
      expect(reports.length, equals(9));
      expect(reports.first.id, equals('new-report-1'));
      expect(reports.first.title, equals('Silver Water Bottle'));
    });

    test('updateReport modifies report, persists and notifies listeners',
        () async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();

      var notifyCount = 0;
      repository.addListener(() {
        notifyCount++;
      });

      final original = (await repository.getReportById('1'))!;
      final updated = original.copyWith(
        description: 'Updated description: found cap nearby.',
        locationNote: 'Walha Medical Tent - Section B',
      );

      await repository.updateReport(updated);

      expect(notifyCount, equals(1));

      final fetched = await repository.getReportById('1');
      expect(fetched!.description,
          equals('Updated description: found cap nearby.'));
      expect(fetched.locationNote, equals('Walha Medical Tent - Section B'));
    });

    test('resolveReport marks status as resolved, updates timestamp and notifies',
        () async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();

      var notifyCount = 0;
      repository.addListener(() {
        notifyCount++;
      });

      final before = (await repository.getReportById('1'))!;
      expect(before.status, equals(ReportStatus.open));

      await repository.resolveReport('1');

      expect(notifyCount, equals(1));

      final after = (await repository.getReportById('1'))!;
      expect(after.status, equals(ReportStatus.resolved));
      expect(
          after.updatedAt.isAfter(before.updatedAt) ||
              after.updatedAt == before.updatedAt,
          isTrue);
    });

    test('Persists changes across a fresh repository instance', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final firstRepo = LocalLostFoundRepository(preferences: prefs);
      final newReport = LostFoundReport(
        id: 'persisted-1',
        type: ReportType.foundPerson,
        status: ReportStatus.open,
        title: 'Child found near Pandharpur',
        description: 'Safe with police in Pandharpur',
        routeStop: RouteStop.pandharpur,
        approximateTime: DateTime(2026, 6, 20),
        createdAt: DateTime(2026, 6, 20),
        updatedAt: DateTime(2026, 6, 20),
      );

      await firstRepo.addReport(newReport);
      await firstRepo.resolveReport('2');

      // Create a fresh instance using same SharedPreferences
      final secondRepo = LocalLostFoundRepository(preferences: prefs);
      final secondRepoReports = await secondRepo.getReports();

      expect(secondRepoReports.length, equals(9));
      expect(secondRepoReports.any((r) => r.id == 'persisted-1'), isTrue);

      final report2 = await secondRepo.getReportById('2');
      expect(report2!.status, equals(ReportStatus.resolved));
    });
  });
}
