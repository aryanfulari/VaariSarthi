import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../l10n/locale_controller.dart';

import '../repositories/lost_found_repository.dart';
import '../utils/app_theme.dart';
import '../utils/lost_found_filter.dart';
import '../utils/lost_found_theme.dart';
import '../widgets/lost_found_scope.dart';
import '../widgets/report_card.dart';
import 'report_selection_screen.dart';

class LostFoundFeedScreen extends StatefulWidget {
  const LostFoundFeedScreen({super.key});

  @override
  State<LostFoundFeedScreen> createState() => _LostFoundFeedScreenState();
}

class _LostFoundFeedScreenState extends State<LostFoundFeedScreen> {
  LostFoundFilterCategory _selectedCategory = LostFoundFilterCategory.all;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      final query = _searchController.text.trim();
      if (_searchQuery != query) {
        setState(() {
          _searchQuery = query;
        });
      }
    });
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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = LostFoundScope.maybeOf(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildSearchBar(l10n),
            _buildFilterRow(l10n),
            const SizedBox(height: 8),
            Expanded(
              child: repo == null
                  ? Center(child: Text(l10n.errorGeneric))
                  : ListenableBuilder(
                      listenable: repo,
                      builder: (context, _) {
                        return _buildContent(context, repo, l10n);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildStackedFABs(context, l10n),
    );
  }

  Widget _buildContent(
    BuildContext context,
    LostFoundRepository repo,
    AppLocalizations l10n,
  ) {
    if (_isLoading && repo.cachedReports.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primaryColor),
      );
    }

    if (_errorMessage != null && repo.cachedReports.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline,
                  size: 48, color: LostFoundTheme.emergencyRed),
              const SizedBox(height: 12),
              Text(
                l10n.errorGeneric,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadInitialData,
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      );
    }

    final allReports = repo.cachedReports;
    if (allReports.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.search_off,
                  size: 64, color: AppTheme.textSecondary),
              const SizedBox(height: 16),
              Text(
                l10n.emptyFeedMessage,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ReportSelectionScreen()),
                  );
                },
                icon: const Icon(Icons.add),
                label: Text(l10n.reportCTA),
              ),
            ],
          ),
        ),
      );
    }

    final filteredReports = filterReports(
      allReports,
      category: _selectedCategory,
      query: _searchQuery,
    );

    if (filteredReports.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.filter_alt_off,
                  size: 56, color: AppTheme.textSecondary),
              const SizedBox(height: 16),
              Text(
                l10n.noFilterResults,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              if (_searchQuery.isNotEmpty) ...[
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    _searchController.clear();
                  },
                  child: Text(l10n.clear),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: AppTheme.primaryColor,
      onRefresh: () async {
        try {
          await repo.refresh();
        } catch (_) {}
      },
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        itemCount: filteredReports.length,
        itemBuilder: (context, index) {
          final report = filteredReports[index];
          return ReportCard(
            key: ValueKey(report.id),
            report: report,
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final localeController = LocaleScope.maybeOf(context);
    final isMarathi = localeController?.isMarathi ?? false;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 38,
            errorBuilder: (c, e, s) =>
                const Icon(Icons.location_on, color: Colors.orange, size: 38),
          ),
          InkWell(
            onTap: () => localeController?.toggle(),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'EN',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color:
                          !isMarathi ? AppTheme.primaryColor : Colors.grey[600],
                    ),
                  ),
                  const Text(
                    ' | ',
                    style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                  ),
                  Text(
                    'मराठी',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color:
                          isMarathi ? AppTheme.primaryColor : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: l10n.searchHint,
            hintStyle:
                const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
            prefixIcon: const Icon(Icons.search,
                color: AppTheme.textSecondary, size: 20),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear,
                        size: 18, color: AppTheme.textSecondary),
                    onPressed: () => _searchController.clear(),
                  )
                : null,
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterRow(AppLocalizations l10n) {
    const filters = [
      LostFoundFilterCategory.all,
      LostFoundFilterCategory.missingPersons,
      LostFoundFilterCategory.lostItems,
      LostFoundFilterCategory.foundItems,
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: filters.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(filterCategoryLabel(l10n, category)),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    _selectedCategory = category;
                  });
                }
              },
              selectedColor: AppTheme.primaryColor,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              side: isSelected
                  ? BorderSide.none
                  : BorderSide(color: Colors.grey[300]!),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStackedFABs(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 70.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: FloatingActionButton(
              heroTag: 'voice_search_fab',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.voiceSearchComingSoon),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              backgroundColor: LostFoundTheme.tertiaryContainer,
              foregroundColor: LostFoundTheme.onTertiaryContainer,
              elevation: 3,
              shape: const CircleBorder(),
              child: const Icon(Icons.mic, size: 24),
            ),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'add_report_fab',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ReportSelectionScreen()),
              );
            },
            backgroundColor: AppTheme.primaryColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }
}
