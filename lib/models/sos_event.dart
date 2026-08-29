enum LocationSource { liveGps, lastKnown, manual, none }

enum ZoneStatus { within, outside, unknown }

enum SosChannel { inApp, smsKeypad }

class MemberLocation {
  final String memberId;
  final double lat;
  final double lng;
  final int updatedAt; // epoch millis
  final LocationSource source;

  MemberLocation({
    required this.memberId,
    required this.lat,
    required this.lng,
    required this.updatedAt,
    required this.source,
  });

  Map<String, dynamic> toJson() {
    return {
      'memberId': memberId,
      'lat': lat,
      'lng': lng,
      'updatedAt': updatedAt,
      'source': source.name,
    };
  }

  factory MemberLocation.fromJson(Map<String, dynamic> json) {
    return MemberLocation(
      memberId: json['memberId'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      updatedAt: json['updatedAt'] as int,
      source: LocationSource.values.firstWhere((e) => e.name == json['source'],
          orElse: () => LocationSource.none),
    );
  }
}

class SosEvent {
  final String id;
  final String subjectMemberId; // WHO needs help
  final String? raisedByMemberId; // null when raised by inbound SMS
  final SosChannel channel;
  final MemberLocation? location; // null is valid — render "Location unknown"
  final int createdAt;
  final bool isSimulated; // drives VsDemoBanner

  SosEvent({
    required this.id,
    required this.subjectMemberId,
    this.raisedByMemberId,
    required this.channel,
    this.location,
    required this.createdAt,
    required this.isSimulated,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subjectMemberId': subjectMemberId,
      'raisedByMemberId': raisedByMemberId,
      'channel': channel.name,
      'location': location?.toJson(),
      'createdAt': createdAt,
      'isSimulated': isSimulated,
    };
  }

  factory SosEvent.fromJson(Map<String, dynamic> json) {
    return SosEvent(
      id: json['id'] as String,
      subjectMemberId: json['subjectMemberId'] as String,
      raisedByMemberId: json['raisedByMemberId'] as String?,
      channel: SosChannel.values.firstWhere((e) => e.name == json['channel'],
          orElse: () => SosChannel.inApp),
      location: json['location'] != null
          ? MemberLocation.fromJson(json['location'] as Map<String, dynamic>)
          : null,
      createdAt: json['createdAt'] as int,
      isSimulated: json['isSimulated'] as bool? ?? false,
    );
  }
}
