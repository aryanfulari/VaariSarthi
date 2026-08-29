import 'dart:io';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/lost_found_item.dart';
import '../screens/report_detail_screen.dart';
import '../utils/app_theme.dart';
import '../utils/date_formatters.dart';
import '../utils/lost_found_theme.dart';
import '../utils/route_stops.dart';
import 'lost_found_scope.dart';

class ReportCard extends StatelessWidget {
  final LostFoundReport report;
  final VoidCallback? onTap;

  const ReportCard({super.key, required this.report, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = LostFoundScope.maybeOf(context);
    final bool isLost =
        report.type == ReportType.lostPerson || report.type == ReportType.lostItem;
    final bool isPerson =
        report.type == ReportType.lostPerson || report.type == ReportType.foundPerson;
    final bool isResolved = report.status == ReportStatus.resolved;

    final badgeText = isLost
        ? (isPerson ? l10n.lostPersonBadge : l10n.lostItemBadge)
        : (isPerson ? l10n.foundPersonBadge : l10n.foundItemBadge);

    final cardContent = Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: isResolved ? 1 : 2,
      child: InkWell(
        onTap: onTap ??
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ReportDetailScreen(reportId: report.id),
                ),
              );
            },
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 6,
                color: isResolved
                    ? LostFoundTheme.resolvedGrey
                    : LostFoundTheme.typeAccentColor(report.type),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isResolved
                                        ? LostFoundTheme.resolvedContainer
                                        : LostFoundTheme.typeContainerColor(
                                            report.type),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    badgeText,
                                    style: TextStyle(
                                      color: isResolved
                                          ? LostFoundTheme.onResolvedContainer
                                          : LostFoundTheme
                                              .typeOnContainerColor(
                                                  report.type),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                                if (isResolved)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: LostFoundTheme.resolvedContainer,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      l10n.statusResolved,
                                      style: const TextStyle(
                                        color: LostFoundTheme.resolvedGrey,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.schedule,
                                        size: 13,
                                        color: AppTheme.textSecondary),
                                    const SizedBox(width: 4),
                                    Text(
                                      formatTimeAgo(l10n, report.createdAt),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppTheme.textSecondary,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert,
                                size: 20, color: AppTheme.textSecondary),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onSelected: (action) async {
                              if (action == 'view_details') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ReportDetailScreen(reportId: report.id),
                                  ),
                                );
                              } else if (action == 'resolve') {
                                if (repo != null) {
                                  await repo.resolveReport(report.id);
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              l10n.reportResolvedSuccess)),
                                    );
                                  }
                                }
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'view_details',
                                child: Text(l10n.viewDetails),
                              ),
                              if (!isResolved && repo != null)
                                PopupMenuItem(
                                  value: 'resolve',
                                  child: Text(l10n.markAsResolved),
                                ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildThumbnail(report, isPerson),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  report.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  report.description,
                                  style:
                                      Theme.of(context).textTheme.bodyMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 16, color: AppTheme.primaryColor),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              report.locationNote ??
                                  routeStopLabel(l10n, report.routeStop),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppTheme.textPrimary),
                            ),
                          ),
                        ],
                      ),
                      if (isPerson && isLost && !isResolved) ...[
                        const SizedBox(height: 12),
                        const Divider(height: 1),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: TextButton.icon(
                            onPressed: () =>
                                _showContactBottomSheet(context, l10n),
                            icon: const Icon(Icons.call,
                                size: 18, color: Colors.white),
                            label: Text(
                              l10n.contactFamily,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              backgroundColor: LostFoundTheme.emergencyRed,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (isResolved) {
      return Opacity(
        opacity: 0.7,
        child: cardContent,
      );
    }
    return cardContent;
  }

  Widget _buildThumbnail(LostFoundReport report, bool isPerson) {
    if (report.photoPath != null && report.photoPath!.isNotEmpty) {
      if (report.photoPath!.startsWith('assets/')) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            report.photoPath!,
            width: 76,
            height: 76,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(isPerson),
          ),
        );
      } else {
        final file = File(report.photoPath!);
        if (file.existsSync()) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              file,
              width: 76,
              height: 76,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(isPerson),
            ),
          );
        }
      }
    }
    return _buildFallbackIcon(isPerson);
  }

  Widget _buildFallbackIcon(bool isPerson) {
    return Container(
      width: 76,
      height: 76,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Icon(
          isPerson ? Icons.person : Icons.shopping_bag,
          size: 36,
          color: Colors.grey[400],
        ),
      ),
    );
  }

  void _showContactBottomSheet(BuildContext context, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final hasContact =
            report.reporterName != null || report.reporterContact != null;

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.contactInformation,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              if (!hasContact)
                Text(
                  l10n.noContactInfo,
                  style: Theme.of(context).textTheme.bodyMedium,
                )
              else ...[
                if (report.reporterName != null) ...[
                  Row(
                    children: [
                      const Icon(Icons.person, color: AppTheme.primaryColor),
                      const SizedBox(width: 12),
                      Text(
                        '${l10n.reporter}: ${report.reporterName}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
                if (report.reporterContact != null) ...[
                  Row(
                    children: [
                      const Icon(Icons.phone, color: AppTheme.primaryColor),
                      const SizedBox(width: 12),
                      Text(
                        '${l10n.phone}: ${report.reporterContact}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ],
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.close),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
