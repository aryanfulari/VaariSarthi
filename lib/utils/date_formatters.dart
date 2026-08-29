import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';

String formatTimeAgo(AppLocalizations l10n, DateTime when) {
  final now = DateTime.now();
  final difference = now.difference(when);

  if (difference.inDays > 0) {
    return l10n.daysAgo(difference.inDays);
  }
  if (difference.inHours > 0) {
    return l10n.hoursAgo(difference.inHours);
  }
  if (difference.inMinutes > 0) {
    return l10n.minutesAgo(difference.inMinutes);
  }
  return l10n.justNow;
}

String formatAbsoluteDateTime(String localeName, DateTime when) {
  return DateFormat.yMMMMd(localeName).add_jm().format(when);
}
