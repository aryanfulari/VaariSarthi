import 'dart:io';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/lost_found_item.dart';
import '../screens/report_detail_screen.dart';
import '../utils/app_theme.dart';
import '../utils/date_formatters.dart';
import '../utils/lost_found_theme.dart';
import '../utils/route_stops.dart';

class RecentReportRow extends StatelessWidget {
  final LostFoundReport report;
  final VoidCallback? onTap;

  const RecentReportRow({
    super.key,
    required this.report,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isLost =
        report.type == ReportType.lostPerson || report.type == ReportType.lostItem;
    final isPerson =
        report.type == ReportType.lostPerson || report.type == ReportType.foundPerson;
    final isResolved = report.status == ReportStatus.resolved;

    final typeLabel = isLost ? l10n.lost : l10n.found;
    final typeColor = isResolved
        ? LostFoundTheme.resolvedGrey
        : (isLost ? LostFoundTheme.emergencyRed : LostFoundTheme.successGreen);

    final rowWidget = InkWell(
      onTap: onTap ??
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ReportDetailScreen(reportId: report.id),
              ),
            );
          },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        child: Row(
          children: [
            _buildAvatar(report, isPerson, isResolved),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        typeLabel,
                        style: TextStyle(
                          color: typeColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const Text(
                        ' • ',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      Expanded(
                        child: Text(
                          report.locationNote ??
                              routeStopLabel(l10n, report.routeStop),
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isResolved) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: LostFoundTheme.resolvedContainer,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            l10n.statusResolved,
                            style: const TextStyle(
                              color: LostFoundTheme.resolvedGrey,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    report.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppTheme.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatTimeAgo(l10n, report.createdAt),
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 22),
          ],
        ),
      ),
    );

    if (isResolved) {
      return Opacity(
        opacity: 0.7,
        child: rowWidget,
      );
    }
    return rowWidget;
  }

  Widget _buildAvatar(LostFoundReport report, bool isPerson, bool isResolved) {
    if (report.photoPath != null && report.photoPath!.isNotEmpty) {
      if (report.photoPath!.startsWith('assets/')) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            report.photoPath!,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                _buildFallbackAvatar(isPerson, isResolved),
          ),
        );
      } else {
        final file = File(report.photoPath!);
        if (file.existsSync()) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.file(
              file,
              width: 44,
              height: 44,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  _buildFallbackAvatar(isPerson, isResolved),
            ),
          );
        }
      }
    }
    return _buildFallbackAvatar(isPerson, isResolved);
  }

  Widget _buildFallbackAvatar(bool isPerson, bool isResolved) {
    final bgColor = isResolved
        ? Colors.grey[200]
        : LostFoundTheme.typeContainerColor(report.type);
    final iconColor = isResolved
        ? Colors.grey[500]
        : LostFoundTheme.typeAccentColor(report.type);

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          isPerson ? Icons.person : Icons.shopping_bag,
          color: iconColor,
          size: 24,
        ),
      ),
    );
  }
}
