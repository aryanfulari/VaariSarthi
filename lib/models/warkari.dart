enum DeviceType { smartphone, keypad, none }

enum Gender { male, female, other }

class MedicalProfile {
  final String? bloodGroup; // "B+"
  final bool hasConditions;
  final String? conditionDetail; // non-null only when hasConditions
  final bool hasAllergies;
  final String? allergyDetail;
  final String? medications;
  final String? emergencyContact;

  MedicalProfile({
    this.bloodGroup,
    required this.hasConditions,
    this.conditionDetail,
    required this.hasAllergies,
    this.allergyDetail,
    this.medications,
    this.emergencyContact,
  });

  Map<String, dynamic> toJson() {
    return {
      'bloodGroup': bloodGroup,
      'hasConditions': hasConditions,
      'conditionDetail': conditionDetail,
      'hasAllergies': hasAllergies,
      'allergyDetail': allergyDetail,
      'medications': medications,
      'emergencyContact': emergencyContact,
    };
  }

  factory MedicalProfile.fromJson(Map<String, dynamic> json) {
    return MedicalProfile(
      bloodGroup: json['bloodGroup'] as String?,
      hasConditions: json['hasConditions'] as bool? ?? false,
      conditionDetail: json['conditionDetail'] as String?,
      hasAllergies: json['hasAllergies'] as bool? ?? false,
      allergyDetail: json['allergyDetail'] as String?,
      medications: json['medications'] as String?,
      emergencyContact: json['emergencyContact'] as String?,
    );
  }

  factory MedicalProfile.empty() {
    return MedicalProfile(
      bloodGroup: null,
      hasConditions: false,
      conditionDetail: null,
      hasAllergies: false,
      allergyDetail: null,
      medications: null,
      emergencyContact: null,
    );
  }
}

class Warkari {
  final String id; // uuid
  final String name;
  final String? phone; // null = no phone at all
  final String? photoPath; // local file path for the MVP
  final int age;
  final Gender gender;
  final DeviceType deviceType;
  final MedicalProfile medical;
  final bool isLeader;

  Warkari({
    required this.id,
    required this.name,
    this.phone,
    this.photoPath,
    required this.age,
    required this.gender,
    required this.deviceType,
    required this.medical,
    required this.isLeader,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'photoPath': photoPath,
      'age': age,
      'gender': gender.name,
      'deviceType': deviceType.name,
      'medical': medical.toJson(),
      'isLeader': isLeader,
    };
  }

  factory Warkari.fromJson(Map<String, dynamic> json) {
    return Warkari(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String?,
      photoPath: json['photoPath'] as String?,
      age: json['age'] as int,
      gender: Gender.values.firstWhere((e) => e.name == json['gender'],
          orElse: () => Gender.other),
      deviceType: DeviceType.values.firstWhere(
          (e) => e.name == json['deviceType'],
          orElse: () => DeviceType.none),
      medical: MedicalProfile.fromJson(
          Map<String, dynamic>.from(json['medical'] as Map? ?? const {})),
      isLeader: json['isLeader'] as bool? ?? false,
    );
  }
}
