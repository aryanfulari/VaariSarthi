class Dindi {
  final String id; // EXACTLY 4 numeric chars, e.g. "4827"
  final String name;
  final String leaderId;
  final int maxSize; // hard cap 10, never higher
  final List<String> memberIds;
  final String? startPoint;
  final String? endPoint;

  Dindi({
    required this.id,
    required this.name,
    required this.leaderId,
    required int maxSize,
    required this.memberIds,
    this.startPoint,
    this.endPoint,
  }) : maxSize = maxSize.clamp(1, 10);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'leaderId': leaderId,
      'maxSize': maxSize,
      'memberIds': memberIds,
      'startPoint': startPoint,
      'endPoint': endPoint,
    };
  }

  factory Dindi.fromJson(Map<String, dynamic> json) {
    return Dindi(
      id: json['id'] as String,
      name: json['name'] as String,
      leaderId: json['leaderId'] as String,
      maxSize: (json['maxSize'] as num?)?.toInt() ?? 10,
      memberIds: List<String>.from(json['memberIds'] as List? ?? []),
      startPoint: json['startPoint'] as String?,
      endPoint: json['endPoint'] as String?,
    );
  }
}
