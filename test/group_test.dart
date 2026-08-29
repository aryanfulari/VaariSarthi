import 'package:flutter_test/flutter_test.dart';
import 'package:vaarisarthi/models/warkari.dart';
import 'package:vaarisarthi/models/dindi.dart';
import 'package:vaarisarthi/services/sms_service.dart'
    show normalizePhoneNumber;

void main() {
  group('SMS Service Normalization Tests', () {
    test('Should strip leading +91 and spaces from phone number', () {
      expect(normalizePhoneNumber('+91 98765 43210'), '9876543210');
      expect(normalizePhoneNumber('09876543210'), '9876543210');
      expect(normalizePhoneNumber('9876543210'), '9876543210');
    });
  });

  group('Warkari Model JSON Serialization', () {
    test('Should correctly convert Warkari to and from JSON', () {
      final medical = MedicalProfile(
        bloodGroup: 'B+',
        hasConditions: true,
        conditionDetail: 'Diabetes',
        hasAllergies: false,
        medications: 'Metformin',
        emergencyContact: '1234567890',
      );

      final warkari = Warkari(
        id: 'user-123',
        name: 'Ganesh Kadam',
        phone: '+919876543210',
        age: 67,
        gender: Gender.male,
        deviceType: DeviceType.keypad,
        medical: medical,
        isLeader: false,
      );

      final jsonMap = warkari.toJson();
      expect(jsonMap['id'], 'user-123');
      expect(jsonMap['name'], 'Ganesh Kadam');
      expect(jsonMap['age'], 67);
      expect(jsonMap['gender'], 'male');
      expect(jsonMap['deviceType'], 'keypad');
      expect(jsonMap['medical']['bloodGroup'], 'B+');
      expect(jsonMap['medical']['hasConditions'], true);
      expect(jsonMap['medical']['conditionDetail'], 'Diabetes');

      final deserialized = Warkari.fromJson(jsonMap);
      expect(deserialized.id, 'user-123');
      expect(deserialized.name, 'Ganesh Kadam');
      expect(deserialized.age, 67);
      expect(deserialized.gender, Gender.male);
      expect(deserialized.deviceType, DeviceType.keypad);
      expect(deserialized.medical.bloodGroup, 'B+');
      expect(deserialized.medical.hasConditions, true);
      expect(deserialized.medical.conditionDetail, 'Diabetes');
    });
  });

  group('Dindi Model Constraint Validation', () {
    test('Should correctly serialize and deserialize Dindi object', () {
      final dindi = Dindi(
        id: '4827',
        name: 'Alandi to Saswad Group',
        leaderId: 'user-123',
        maxSize: 10,
        memberIds: ['user-123', 'user-456'],
        startPoint: 'Alandi',
        endPoint: 'Pandharpur',
      );

      final jsonMap = dindi.toJson();
      expect(jsonMap['id'], '4827');
      expect(jsonMap['maxSize'], 10);
      expect(jsonMap['memberIds'].length, 2);

      final deserialized = Dindi.fromJson(jsonMap);
      expect(deserialized.id, '4827');
      expect(deserialized.maxSize, 10);
      expect(deserialized.memberIds.length, 2);
    });

    test('Caps a supplied group size at ten members', () {
      final dindi = Dindi(
        id: '1234',
        name: 'Test',
        leaderId: 'leader',
        maxSize: 99,
        memberIds: const ['leader'],
      );

      expect(dindi.maxSize, 10);
    });
  });
}
