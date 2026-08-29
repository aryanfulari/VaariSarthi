import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../l10n/locale_controller.dart';
import '../models/lost_found_item.dart';
import '../repositories/local_lost_found_repository.dart';
import '../utils/app_theme.dart';
import '../utils/lost_found_filter.dart';
import '../widgets/report_card.dart';
import 'report_selection_screen.dart';

class LostFoundFeedScreen extends StatefulWidget {
  const LostFoundFeedScreen({super.key});

  @override
  State<LostFoundFeedScreen> createState() => _LostFoundFeedScreenState();
}

class _LostFoundFeedScreenState extends State<LostFoundFeedScreen> {
  LostFoundFilterCategory selectedCategory = LostFoundFilterCategory.all;

  final List<LostFoundReport> mockReports =
      LocalLostFoundRepository.initialSeedReports.take(3).toList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildFilterRow(l10n),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: mockReports.length,
                itemBuilder: (context, index) {
                  return ReportCard(report: mockReports[index]);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80.0),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const ReportSelectionScreen()),
            );
          },
          backgroundColor: AppTheme.primaryColor,
          child: const Icon(Icons.add, color: Colors.white, size: 30),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final localeController = LocaleScope.maybeOf(context);
    final isMarathi = localeController?.isMarathi ?? false;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 40,
            errorBuilder: (c, e, s) =>
                const Icon(Icons.location_on, color: Colors.orange, size: 40),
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
                      color:
                          !isMarathi ? AppTheme.primaryColor : Colors.grey[600],
                    ),
                  ),
                  const Text(
                    ' | ',
                    style: TextStyle(
                        color: Colors.grey, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'मराठी',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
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

  Widget _buildFilterRow(AppLocalizations l10n) {
    final filters = [
      LostFoundFilterCategory.all,
      LostFoundFilterCategory.missingPersons,
      LostFoundFilterCategory.lostItems,
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: filters.map((category) {
          final isSelected = selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(filterCategoryLabel(l10n, category)),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  selectedCategory = category;
                });
              },
              selectedColor: AppTheme.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }
}
