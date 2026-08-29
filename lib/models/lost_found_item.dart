import '../utils/route_stops.dart';

enum ReportType {
  lostPerson,
  lostItem,
  foundPerson,
  foundItem,
}

enum ReportStatus {
  open,
  resolved,
}

class LostFoundReport {
  final String id;
  final ReportType type;
  final ReportStatus status;
  final String title;
  final String description;
  final String? photoPath;
  final RouteStop routeStop;
  final String? locationNote;
  final DateTime approximateTime;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? reporterName;
  final String? reporterContact;
  final String? approxAgeBand;
  final String? gender;
  final String? itemCategory;

  const LostFoundReport({
    required this.id,
    required this.type,
    this.status = ReportStatus.open,
    required this.title,
    required this.description,
    this.photoPath,
    required this.routeStop,
    this.locationNote,
    required this.approximateTime,
    required this.createdAt,
    required this.updatedAt,
    this.reporterName,
    this.reporterContact,
    this.approxAgeBand,
    this.gender,
    this.itemCategory,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'status': status.name,
      'title': title,
      'description': description,
      'photoPath': photoPath,
      'routeStop': routeStop.name,
      'locationNote': locationNote,
      'approximateTime': approximateTime.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'reporterName': reporterName,
      'reporterContact': reporterContact,
      'approxAgeBand': approxAgeBand,
      'gender': gender,
      'itemCategory': itemCategory,
    };
  }

  factory LostFoundReport.fromJson(Map<String, dynamic> json) {
    return LostFoundReport(
      id: json['id'] as String,
      type: ReportType.values.byName(json['type'] as String),
      status: ReportStatus.values.byName(json['status'] as String),
      title: json['title'] as String,
      description: json['description'] as String,
      photoPath: json['photoPath'] as String?,
      routeStop: RouteStop.values.byName(json['routeStop'] as String),
      locationNote: json['locationNote'] as String?,
      approximateTime: DateTime.parse(json['approximateTime'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      reporterName: json['reporterName'] as String?,
      reporterContact: json['reporterContact'] as String?,
      approxAgeBand: json['approxAgeBand'] as String?,
      gender: json['gender'] as String?,
      itemCategory: json['itemCategory'] as String?,
    );
  }

  LostFoundReport copyWith({
    String? id,
    ReportType? type,
    ReportStatus? status,
    String? title,
    String? description,
    String? photoPath,
    RouteStop? routeStop,
    String? locationNote,
    DateTime? approximateTime,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? reporterName,
    String? reporterContact,
    String? approxAgeBand,
    String? gender,
    String? itemCategory,
  }) {
    return LostFoundReport(
      id: id ?? this.id,
      type: type ?? this.type,
      status: status ?? this.status,
      title: title ?? this.title,
      description: description ?? this.description,
      photoPath: photoPath ?? this.photoPath,
      routeStop: routeStop ?? this.routeStop,
      locationNote: locationNote ?? this.locationNote,
      approximateTime: approximateTime ?? this.approximateTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      reporterName: reporterName ?? this.reporterName,
      reporterContact: reporterContact ?? this.reporterContact,
      approxAgeBand: approxAgeBand ?? this.approxAgeBand,
      gender: gender ?? this.gender,
      itemCategory: itemCategory ?? this.itemCategory,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LostFoundReport &&
        other.id == id &&
        other.type == type &&
        other.status == status &&
        other.title == title &&
        other.description == description &&
        other.photoPath == photoPath &&
        other.routeStop == routeStop &&
        other.locationNote == locationNote &&
        other.approximateTime == approximateTime &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.reporterName == reporterName &&
        other.reporterContact == reporterContact &&
        other.approxAgeBand == approxAgeBand &&
        other.gender == gender &&
        other.itemCategory == itemCategory;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      type,
      status,
      title,
      description,
      photoPath,
      routeStop,
      locationNote,
      approximateTime,
      createdAt,
      updatedAt,
      reporterName,
      reporterContact,
      approxAgeBand,
      gender,
      itemCategory,
    );
  }

  String get timeAgo {
    final difference = DateTime.now().difference(createdAt);
    if (difference.inDays > 0) return '${difference.inDays} days ago';
    if (difference.inHours > 0) return '${difference.inHours} hrs ago';
    if (difference.inMinutes > 0) return '${difference.inMinutes} mins ago';
    return 'Just now';
  }
}
