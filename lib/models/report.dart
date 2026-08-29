enum ReportKind { lostItem, foundItem, lostPerson }

class LostFoundReport {
  final String id;
  final ReportKind kind;
  final String title;
  final String description;
  final String? photoPath;
  final double? lat;
  final double? lng; // both optional BY DESIGN
  final int? occurredAt; // optional BY DESIGN
  final String reporterId;
  final bool isResolved;
  final bool isRoutedToGroup;
  final String? routedGroupId;

  LostFoundReport({
    required this.id,
    required this.kind,
    required this.title,
    required this.description,
    this.photoPath,
    this.lat,
    this.lng,
    this.occurredAt,
    required this.reporterId,
    required this.isResolved,
    this.isRoutedToGroup = false,
    this.routedGroupId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kind': kind.name,
      'title': title,
      'description': description,
      'photoPath': photoPath,
      'lat': lat,
      'lng': lng,
      'occurredAt': occurredAt,
      'reporterId': reporterId,
      'isResolved': isResolved,
      'isRoutedToGroup': isRoutedToGroup,
      'routedGroupId': routedGroupId,
    };
  }

  factory LostFoundReport.fromJson(Map<String, dynamic> json) {
    return LostFoundReport(
      id: json['id'] as String,
      kind: ReportKind.values.firstWhere((e) => e.name == json['kind'],
          orElse: () => ReportKind.lostItem),
      title: json['title'] as String,
      description: json['description'] as String,
      photoPath: json['photoPath'] as String?,
      lat: json['lat'] != null ? (json['lat'] as num).toDouble() : null,
      lng: json['lng'] != null ? (json['lng'] as num).toDouble() : null,
      occurredAt: json['occurredAt'] as int?,
      reporterId: json['reporterId'] as String,
      isResolved: json['isResolved'] as bool? ?? false,
      isRoutedToGroup: json['isRoutedToGroup'] as bool? ?? false,
      routedGroupId: json['routedGroupId'] as String?,
    );
  }
}

class MatchCandidate {
  final String lostId;
  final String foundId;
  final double score; // 0.0 .. 1.0
  final List<String> reasons; // "colour match", "within 2 km", "same day"

  MatchCandidate({
    required this.lostId,
    required this.foundId,
    required this.score,
    required this.reasons,
  });

  Map<String, dynamic> toJson() {
    return {
      'lostId': lostId,
      'foundId': foundId,
      'score': score,
      'reasons': reasons,
    };
  }

  factory MatchCandidate.fromJson(Map<String, dynamic> json) {
    return MatchCandidate(
      lostId: json['lostId'] as String,
      foundId: json['foundId'] as String,
      score: (json['score'] as num).toDouble(),
      reasons: List<String>.from(json['reasons'] as List? ?? []),
    );
  }
}
