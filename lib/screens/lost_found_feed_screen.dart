import 'package:flutter/material.dart';
import '../models/lost_found_item.dart';
import '../widgets/report_card.dart';
import '../utils/app_theme.dart';
import 'report_selection_screen.dart';

class LostFoundFeedScreen extends StatefulWidget {
  const LostFoundFeedScreen({super.key});

  @override
  State<LostFoundFeedScreen> createState() => _LostFoundFeedScreenState();
}

class _LostFoundFeedScreenState extends State<LostFoundFeedScreen> {
  String selectedFilter = 'All Reports';

  final List<LostFoundReport> mockReports = [
    LostFoundReport(
      id: '1',
      title: 'Vithalrao Shinde, 72',
      description: 'Wearing white kurta, black cap. Last seen near the main medical tent.',
      location: 'Near Walha Medical Tent',
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      type: ReportType.lostPerson,
      // Using placeholder text for images since actual assets might not be exactly these names
      //imageUrl: 'assets/screen.png', 
    ),
    LostFoundReport(
      id: '2',
      title: 'Cloth Bag with Belongings',
      description: 'Found a small saffron cloth bag containing a steel water bottle...',
      location: 'Left at Camp 4 Desk',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      type: ReportType.foundItem,
    ),
    LostFoundReport(
      id: '3',
      title: 'Brown Leather Wallet',
      description: 'Lost my wallet containing ID cards and some cash somewhere during the morning walk.',
      location: 'Between Saswad and Jejuri',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      type: ReportType.lostItem,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilterRow(),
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
        padding: const EdgeInsets.only(bottom: 80.0), // Adjust for bottom nav
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ReportSelectionScreen()),
            );
          },
          backgroundColor: AppTheme.primaryColor,
          child: const Icon(Icons.add, color: Colors.white, size: 30),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset('assets/logo.png', height: 40, errorBuilder: (c, e, s) => const Icon(Icons.location_on, color: Colors.orange, size: 40)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('EN | मराठी', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    final filters = ['All Reports', 'Missing Persons', 'Lost Items'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  selectedFilter = filter;
                });
              },
              selectedColor: AppTheme.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }
}
