enum ReportType { lostPerson, lostItem, foundPerson, foundItem }

class LostFoundReport {
  final String id;
  final String title;
  final String description;
  final String location;
  final DateTime timestamp;
  final ReportType type;
  final String? imageUrl;
  final String? contactInfo;
  final bool isResolved;
  final Map<String, dynamic>? additionalDetails;

  LostFoundReport({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.timestamp,
    required this.type,
    this.imageUrl,
    this.contactInfo,
    this.isResolved = false,
    this.additionalDetails,
  });

  String get timeAgo {
    final difference = DateTime.now().difference(timestamp);
    if (difference.inDays > 0) return '${difference.inDays} days ago';
    if (difference.inHours > 0) return '${difference.inHours} hrs ago';
    if (difference.inMinutes > 0) return '${difference.inMinutes} mins ago';
    return 'Just now';
  }
}
