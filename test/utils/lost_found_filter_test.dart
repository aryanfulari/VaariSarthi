import 'package:flutter_test/flutter_test.dart';
import 'package:vaarisarthi_final/models/lost_found_item.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/utils/lost_found_filter.dart';
import 'package:vaarisarthi_final/utils/route_stops.dart';

void main() {
  group('Lost & Found Filter Helper Tests', () {
    final seedReports = LocalLostFoundRepository.initialSeedReports;

    test('Filters by Category: All Reports', () {
      final filtered = filterReports(
        seedReports,
        category: LostFoundFilterCategory.all,
      );
      expect(filtered.length, equals(seedReports.length));
    });

    test('Filters by Category: Missing Persons (includes lostPerson and foundPerson)', () {
      final filtered = filterReports(
        seedReports,
        category: LostFoundFilterCategory.missingPersons,
      );
      expect(filtered.every((r) => r.type == ReportType.lostPerson || r.type == ReportType.foundPerson), isTrue);
      expect(filtered.length, equals(6)); // 3 lostPerson + 3 foundPerson in seed
    });

    test('Filters by Category: Lost Items', () {
      final filtered = filterReports(
        seedReports,
        category: LostFoundFilterCategory.lostItems,
      );
      expect(filtered.every((r) => r.type == ReportType.lostItem), isTrue);
      expect(filtered.length, equals(1)); // 1 lostItem in seed
    });

    test('Filters by Category: Found Items', () {
      final filtered = filterReports(
        seedReports,
        category: LostFoundFilterCategory.foundItems,
      );
      expect(filtered.every((r) => r.type == ReportType.foundItem), isTrue);
      expect(filtered.length, equals(1)); // 1 foundItem in seed
    });

    test('Filters by specific ReportType', () {
      final lostPersons = filterReports(seedReports, type: ReportType.lostPerson);
      expect(lostPersons.length, equals(3));
      expect(lostPersons.every((r) => r.type == ReportType.lostPerson), isTrue);

      final foundPersons = filterReports(seedReports, type: ReportType.foundPerson);
      expect(foundPersons.length, equals(3));
      expect(foundPersons.every((r) => r.type == ReportType.foundPerson), isTrue);
    });

    test('Filters by specific ReportStatus', () {
      final openReports = filterReports(seedReports, status: ReportStatus.open);
      expect(openReports.length, equals(7));
      expect(openReports.every((r) => r.status == ReportStatus.open), isTrue);

      final resolvedReports = filterReports(seedReports, status: ReportStatus.resolved);
      expect(resolvedReports.length, equals(1));
      expect(resolvedReports.first.id, equals('8'));
      expect(resolvedReports.first.status, equals(ReportStatus.resolved));
    });

    test('Filters by RouteStop', () {
      final walhaReports = filterReports(seedReports, routeStop: RouteStop.walha);
      expect(walhaReports.length, equals(2));
      expect(walhaReports.every((r) => r.routeStop == RouteStop.walha), isTrue);

      final phaltanReports = filterReports(seedReports, routeStop: RouteStop.phaltan);
      expect(phaltanReports.length, equals(1));
      expect(phaltanReports.first.title, equals('सीता जाधव'));
    });

    test('Filters by Search Query in English and Devanagari', () {
      final queryMarathi = filterReports(seedReports, query: 'सीता');
      expect(queryMarathi.length, equals(1));
      expect(queryMarathi.first.title, equals('सीता जाधव'));

      final queryEnglish = filterReports(seedReports, query: 'wallet');
      expect(queryEnglish.length, equals(1));
      expect(queryEnglish.first.title, equals('Brown Leather Wallet'));

      final queryLocation = filterReports(seedReports, query: 'Medical Tent');
      expect(queryLocation.length, equals(1));
      expect(queryLocation.first.id, equals('1'));
    });

    test('LostFoundFilter object apply helper with multiple criteria', () {
      const filter = LostFoundFilter(
        category: LostFoundFilterCategory.missingPersons,
        status: ReportStatus.open,
        routeStop: RouteStop.walha,
      );

      final result = filter.apply(seedReports);
      expect(result.length, equals(2));
      expect(result.every((r) => r.routeStop == RouteStop.walha && r.status == ReportStatus.open), isTrue);
    });

    test('LostFoundFilterCategory fromLabel helper', () {
      expect(LostFoundFilterCategory.fromLabel('All Reports'), LostFoundFilterCategory.all);
      expect(LostFoundFilterCategory.fromLabel('missing persons'), LostFoundFilterCategory.missingPersons);
      expect(LostFoundFilterCategory.fromLabel('Lost Items'), LostFoundFilterCategory.lostItems);
      expect(LostFoundFilterCategory.fromLabel('Found Items'), LostFoundFilterCategory.foundItems);
      expect(LostFoundFilterCategory.fromLabel('unknown'), LostFoundFilterCategory.all);
    });
  });
}
