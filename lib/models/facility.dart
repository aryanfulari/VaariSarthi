enum FacilityType { water, toilet, medical, police, food, rest, halt }

class Facility {
  final String id;
  final FacilityType type;
  final String name;
  final double lat;
  final double lng;
  final String? note;

  Facility({
    required this.id,
    required this.type,
    required this.name,
    required this.lat,
    required this.lng,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'name': name,
      'lat': lat,
      'lng': lng,
      'note': note,
    };
  }

  factory Facility.fromJson(Map<String, dynamic> json) {
    return Facility(
      id: json['id'] as String,
      type: FacilityType.values.firstWhere((e) => e.name == json['type'],
          orElse: () => FacilityType.rest),
      name: json['name'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      note: json['note'] as String?,
    );
  }
}
