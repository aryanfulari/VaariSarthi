import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';
import 'lost_found_feed_screen.dart';
import 'sos_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 3; // Default to Lost & Found based on screenshots

  final List<Widget> _screens = [
    const PlaceholderScreen(title: 'Home'),
    const PlaceholderScreen(title: 'Route'),
    const PlaceholderScreen(title: 'Dindi'),
    const LostFoundFeedScreen(),
    const PlaceholderScreen(title: 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      floatingActionButton: _currentIndex == 3 ? FloatingActionButton(
        onPressed: () {
          // SOS is technically a separate feature but often linked or accessible
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SosScreen()));
        },
        backgroundColor: const Color(0xFFC0392B),
        child: const Text('SOS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ) : null,
    );
  }
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title Screen Placeholder')),
    );
  }
}
