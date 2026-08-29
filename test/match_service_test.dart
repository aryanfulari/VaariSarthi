import 'package:flutter_test/flutter_test.dart';
import 'package:vaarisarthi/services/match_service.dart';
import 'package:vaarisarthi/models/report.dart';
import 'package:vaarisarthi/models/warkari.dart';

void main() {
  group('MatchService Scored Rules Engine Tests', () {
    test('Should calculate high score for high overlap, color, close proximity, and same time', () {
      final lost = LostFoundReport(
        id: 'lost-1',
        kind: ReportKind.lostItem,
        title: 'Red bag lost',
        description: 'Lost my red shoulder bag near Saswad',
        reporterId: 'reporter-1',
        isResolved: false,
        lat: 18.3444,
        lng: 74.0305,
        occurredAt: 10000000,
      );

      final found = LostFoundReport(
        id: 'found-1',
        kind: ReportKind.foundItem,
        title: 'Red shoulder bag found',
        description: 'Found a red shoulder bag in Saswad street',
        reporterId: 'reporter-2',
        isResolved: false,
        lat: 18.3450, // very close (~100m)
        lng: 74.0310,
        occurredAt: 10000000, // same time
      );

      final score = MatchService.calculateMatchScore(lost, found);
      
      // Jaccard word overlap: red, bag, shoulder, lost/found, saswad
      // Color match: red matches red
      // Proximity: distance is ~110m (should be close to 1.0 score)
      // Time window: difference is 0 (should be 1.0 score)
      // Overall score should be well above the 0.45 threshold
      expect(score, greaterThan(0.6));
      expect(score, lessThanOrEqualTo(1.0));
    });

    test('Should calculate low score for unrelated descriptions and locations', () {
      final lost = LostFoundReport(
        id: 'lost-2',
        kind: ReportKind.lostItem,
        title: 'Blue water bottle',
        description: 'Lost steel blue water bottle',
        reporterId: 'reporter-1',
        isResolved: false,
        lat: 18.6756, // Alandi
        lng: 73.8864,
        occurredAt: 10000000,
      );

      final found = LostFoundReport(
        id: 'found-2',
        kind: ReportKind.foundItem,
        title: 'Black leather wallet',
        description: 'Found a black leather wallet on road',
        reporterId: 'reporter-2',
        isResolved: false,
        lat: 17.6781, // Pandharpur (~170km away)
        lng: 75.3278,
        occurredAt: 20000000, // different time
      );

      final score = MatchService.calculateMatchScore(lost, found);
      
      // No description overlap
      // No color match
      // Proximity is ~0
      // Time difference is large
      expect(score, lessThan(0.2));
    });

    test('Should match group member bypass directly for lost person matching group member details', () {
      final groupMembers = [
        Warkari(
          id: 'member-1',
          name: 'Vitthal Rao',
          age: 58,
          gender: Gender.male,
          deviceType: DeviceType.keypad,
          isLeader: false,
          medical: MedicalProfile(
            bloodGroup: 'O+',
            hasConditions: false,
            emergencyContact: '9823012345',
          ),
        ),
        Warkari(
          id: 'member-2',
          name: 'Ganesh Kadam',
          age: 34,
          gender: Gender.male,
          deviceType: DeviceType.smartphone,
          isLeader: true,
          medical: MedicalProfile(
            bloodGroup: 'B+',
            hasConditions: false,
            emergencyContact: '9823012346',
          ),
        )
      ];

      final report = LostFoundReport(
        id: 'lost-person-1',
        kind: ReportKind.lostPerson,
        title: 'Looking for Vitthal Rao',
        description: 'Vitthal Rao aged 58 years went missing near temple',
        reporterId: 'reporter-1',
        isResolved: false,
        lat: 18.1722,
        lng: 74.2256,
        occurredAt: DateTime.now().millisecondsSinceEpoch,
      );

      // Perform matching
      final match = MatchService.findGroupMemberMatch(report, groupMembers);
      
      expect(match, isNotNull);
      expect(match!.id, 'member-1');
      expect(match.name, 'Vitthal Rao');
    });

    test('Should not bypass if name matches but age is significantly different', () {
      final groupMembers = [
        Warkari(
          id: 'member-1',
          name: 'Vitthal Rao',
          age: 58,
          gender: Gender.male,
          deviceType: DeviceType.keypad,
          isLeader: false,
          medical: MedicalProfile(
            bloodGroup: 'O+',
            hasConditions: false,
            emergencyContact: '9823012345',
          ),
        ),
      ];

      final report = LostFoundReport(
        id: 'lost-person-2',
        kind: ReportKind.lostPerson,
        title: 'Looking for Vitthal Rao',
        description: 'Vitthal Rao aged 18 years went missing near temple', // Different age in description
        reporterId: 'reporter-1',
        isResolved: false,
        lat: 18.1722,
        lng: 74.2256,
        occurredAt: DateTime.now().millisecondsSinceEpoch,
      );

      final match = MatchService.findGroupMemberMatch(report, groupMembers);
      expect(match, isNull);
    });
  });
}
