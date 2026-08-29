import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/lost_found_item.dart';
import '../repositories/lost_found_repository.dart';
import '../utils/app_theme.dart';
import '../widgets/lost_found_scope.dart';
import '../widgets/recent_report_row.dart';
import 'report_item_screen.dart';
import 'report_person_screen.dart';

class ReportSelectionScreen extends StatefulWidget {
  const ReportSelectionScreen({super.key});

  @override
  State<ReportSelectionScreen> createState() => _ReportSelectionScreenState();
}

class _ReportSelectionScreenState extends State<ReportSelectionScreen> {
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  Future<void> _loadInitialData() async {
    final repo = LostFoundScope.maybeOf(context);
    if (repo == null) return;
    if (repo.cachedReports.isEmpty) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
      try {
        await repo.getReports();
      } catch (e) {
        setState(() {
          _errorMessage = e.toString();
        });
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = LostFoundScope.maybeOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.lostAndFound),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.lostAndFound,
              style: Theme.of(context)
                  .textTheme
                  .displayLarge
                  ?.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.reportSelectionSubtitle,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 32),
            _buildOptionCard(
              context,
              icon: Icons.person_add_alt_1_outlined,
              title: l10n.reportLostPerson,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ReportPersonScreen()),
                );
              },
            ),
            const SizedBox(height: 16),
            _buildOptionCard(
              context,
              icon: Icons.shopping_bag_outlined,
              title: l10n.reportLostBelonging,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ReportItemScreen()),
                );
              },
            ),
            const SizedBox(height: 32),
            Text(
              l10n.recentReports,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            if (repo != null)
              ListenableBuilder(
                listenable: repo,
                builder: (context, _) {
                  return _buildRecentReportsList(context, repo, l10n);
                },
              )
            else
              Center(
                child: Text(
                  l10n.errorGeneric,
                  style: const TextStyle(color: AppTheme.textSecondary),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentReportsList(
    BuildContext context,
    LostFoundRepository repo,
    AppLocalizations l10n,
  ) {
    if (_isLoading && repo.cachedReports.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: CircularProgressIndicator(color: AppTheme.primaryColor),
        ),
      );
    }

    if (_errorMessage != null && repo.cachedReports.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Text(
          l10n.errorGeneric,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }

    final allReports = repo.cachedReports;
    if (allReports.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Text(
          l10n.noReportsYet,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    final recentReports = (List<LostFoundReport>.from(allReports)
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt)))
        .take(5)
        .toList();

    return Column(
      children: recentReports
          .map((report) => RecentReportRow(
                key: ValueKey(report.id),
                report: report,
              ))
          .toList(),
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.textPrimary, size: 28),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
