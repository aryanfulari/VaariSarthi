import 'dart:io';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/lost_found_item.dart';
import '../models/report_options.dart';
import '../utils/app_theme.dart';
import '../utils/date_formatters.dart';
import '../utils/lost_found_theme.dart';
import '../utils/route_stops.dart';
import '../widgets/lost_found_scope.dart';

class ReportDetailScreen extends StatelessWidget {
  final String reportId;

  const ReportDetailScreen({super.key, required this.reportId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = LostFoundScope.of(context);

    return ListenableBuilder(
      listenable: repo,
      builder: (context, _) {
        final reports = repo.cachedReports;
        final report = reports.cast<LostFoundReport?>().firstWhere(
              (r) => r?.id == reportId,
              orElse: () => null,
            );

        if (report == null) {
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.reportDetails),
            ),
            body: Center(
              child: Text(l10n.noReportsFound),
            ),
          );
        }

        final isPerson = report.type == ReportType.lostPerson ||
            report.type == ReportType.foundPerson;
        final isLost = report.type == ReportType.lostPerson ||
            report.type == ReportType.lostItem;
        final isResolved = report.status == ReportStatus.resolved;

        final badgeText = isLost
            ? (isPerson ? l10n.lostPersonBadge : l10n.lostItemBadge)
            : (isPerson ? l10n.foundPersonBadge : l10n.foundItemBadge);

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.reportDetails),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPhoto(report, isPerson),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isResolved
                            ? LostFoundTheme.resolvedContainer
                            : LostFoundTheme.typeContainerColor(report.type),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badgeText,
                        style: TextStyle(
                          color: isResolved
                              ? LostFoundTheme.onResolvedContainer
                              : LostFoundTheme.typeOnContainerColor(
                                  report.type),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: isResolved
                            ? LostFoundTheme.resolvedContainer
                            : const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isResolved ? l10n.statusResolved : l10n.statusOpen,
                        style: TextStyle(
                          color: isResolved
                              ? LostFoundTheme.resolvedGrey
                              : const Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  report.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  report.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 12),
                _buildDetailRow(
                  icon: Icons.location_on_outlined,
                  label: l10n.location,
                  value: report.locationNote ??
                      routeStopLabel(l10n, report.routeStop),
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  icon: Icons.access_time,
                  label: l10n.approximateTime,
                  value: formatAbsoluteDateTime(
                      Localizations.localeOf(context).languageCode,
                      report.approximateTime),
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  icon: Icons.calendar_today_outlined,
                  label: l10n.reportedOn,
                  value: formatAbsoluteDateTime(
                      Localizations.localeOf(context).languageCode,
                      report.createdAt),
                ),
                if (report.approxAgeBand != null &&
                    report.approxAgeBand!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: Icons.cake_outlined,
                    label: l10n.approxAgeLabel,
                    value: displayAgeBand(l10n, report.approxAgeBand),
                  ),
                ],
                if (report.reporterName != null ||
                    report.reporterContact != null) ...[
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: Icons.person_outline,
                    label: l10n.reporter,
                    value: [
                      if (report.reporterName != null) report.reporterName!,
                      if (report.reporterContact != null)
                        report.reporterContact!,
                    ].join(' • '),
                  ),
                ],
                const SizedBox(height: 24),
                if (!isResolved)
                  ElevatedButton(
                    onPressed: () async {
                      await repo.resolveReport(report.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.reportResolvedSuccess)),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: LostFoundTheme.successGreen,
                    ),
                    child: Text(l10n.markAsResolved),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPhoto(LostFoundReport report, bool isPerson) {
    if (report.photoPath != null && report.photoPath!.isNotEmpty) {
      if (report.photoPath!.startsWith('assets/')) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            report.photoPath!,
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _buildFallback(isPerson),
          ),
        );
      } else {
        final file = File(report.photoPath!);
        if (file.existsSync()) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              file,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildFallback(isPerson),
            ),
          );
        }
      }
    }
    return _buildFallback(isPerson);
  }

  Widget _buildFallback(bool isPerson) {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Icon(
          isPerson ? Icons.person : Icons.shopping_bag,
          size: 64,
          color: Colors.grey[400],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppTheme.primaryColor),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
