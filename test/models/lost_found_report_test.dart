import 'package:flutter_test/flutter_test.dart';
import 'package:vaarisarthi_final/models/lost_found_item.dart';
import 'package:vaarisarthi_final/utils/route_stops.dart';

void main() {
  group('LostFoundReport Model Tests', () {
    final baseTime = DateTime(2026, 6, 20, 10, 30);
    final reportFull = LostFoundReport(
      id: 'test-1',
      type: ReportType.lostPerson,
      status: ReportStatus.open,
      title: 'विठ्ठल शिंदे',
      description: 'पांढरा कुर्ता, काळी टोपी घातलेले आहेत.',
      photoPath: '/path/to/photo.jpg',
      routeStop: RouteStop.walha,
      locationNote: 'Near Walha Tent',
      approximateTime: baseTime,
      createdAt: baseTime,
      updatedAt: baseTime,
      reporterName: 'ज्ञानेश्वर शिंदे',
      reporterContact: '+91 9876543210',
      approxAgeBand: '70-75',
      gender: 'Male',
      itemCategory: null,
    );

    final reportMinimal = LostFoundReport(
      id: 'test-2',
      type: ReportType.foundItem,
      status: ReportStatus.resolved,
      title: 'Found Bag',
      description: 'Cloth bag near desk',
      routeStop: RouteStop.saswad,
      approximateTime: baseTime,
      createdAt: baseTime,
      updatedAt: baseTime,
    );

    test('toJson and fromJson round-trip with full fields', () {
      final json = reportFull.toJson();
      expect(json['id'], 'test-1');
      expect(json['type'], 'lostPerson');
      expect(json['status'], 'open');
      expect(json['routeStop'], 'walha');
      expect(json['title'], 'विठ्ठल शिंदे');
      expect(json['approxAgeBand'], '70-75');

      final reconstructed = LostFoundReport.fromJson(json);
      expect(reconstructed, equals(reportFull));
      expect(reconstructed.hashCode, equals(reportFull.hashCode));
    });

    test('toJson and fromJson round-trip with nullable fields set to null', () {
      final json = reportMinimal.toJson();
      expect(json['id'], 'test-2');
      expect(json['type'], 'foundItem');
      expect(json['status'], 'resolved');
      expect(json['routeStop'], 'saswad');
      expect(json['photoPath'], isNull);
      expect(json['locationNote'], isNull);
      expect(json['reporterName'], isNull);
      expect(json['reporterContact'], isNull);
      expect(json['approxAgeBand'], isNull);
      expect(json['gender'], isNull);
      expect(json['itemCategory'], isNull);

      final reconstructed = LostFoundReport.fromJson(json);
      expect(reconstructed, equals(reportMinimal));
    });

    test('copyWith creates modified copy and preserves other fields', () {
      final updated = reportFull.copyWith(
        status: ReportStatus.resolved,
        locationNote: 'Reunited at temple',
        updatedAt: baseTime.add(const Duration(hours: 2)),
      );

      expect(updated.id, reportFull.id);
      expect(updated.title, reportFull.title);
      expect(updated.status, ReportStatus.resolved);
      expect(updated.locationNote, 'Reunited at temple');
      expect(updated.updatedAt, baseTime.add(const Duration(hours: 2)));
      expect(updated.reporterName, reportFull.reporterName);
      expect(updated, isNot(equals(reportFull)));
    });

    test('equality and hashCode contract', () {
      final duplicate = LostFoundReport(
        id: 'test-1',
        type: ReportType.lostPerson,
        status: ReportStatus.open,
        title: 'विठ्ठल शिंदे',
        description: 'पांढरा कुर्ता, काळी टोपी घातलेले आहेत.',
        photoPath: '/path/to/photo.jpg',
        routeStop: RouteStop.walha,
        locationNote: 'Near Walha Tent',
        approximateTime: baseTime,
        createdAt: baseTime,
        updatedAt: baseTime,
        reporterName: 'ज्ञानेश्वर शिंदे',
        reporterContact: '+91 9876543210',
        approxAgeBand: '70-75',
        gender: 'Male',
        itemCategory: null,
      );

      expect(reportFull == duplicate, isTrue);
      expect(reportFull.hashCode, equals(duplicate.hashCode));
      expect(reportFull == reportMinimal, isFalse);
    });

    test('timeAgo calculates human-readable string', () {
      final now = DateTime.now();
      final recentReport = LostFoundReport(
        id: 'recent',
        type: ReportType.lostItem,
        title: 'Keys',
        description: 'Lost keys',
        routeStop: RouteStop.pune,
        approximateTime: now,
        createdAt: now.subtract(const Duration(minutes: 5)),
        updatedAt: now,
      );
      expect(recentReport.timeAgo, '5 mins ago');

      final hoursAgoReport = recentReport.copyWith(
        createdAt: now.subtract(const Duration(hours: 3)),
      );
      expect(hoursAgoReport.timeAgo, '3 hrs ago');

      final daysAgoReport = recentReport.copyWith(
        createdAt: now.subtract(const Duration(days: 2)),
      );
      expect(daysAgoReport.timeAgo, '2 days ago');
    });
  });
}
