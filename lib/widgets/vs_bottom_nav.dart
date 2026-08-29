import 'package:flutter/material.dart';
import '../theme/colors.dart';

class VsBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const VsBottomNav({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: VsColors.terracotta,
      unselectedItemColor: VsColors.outline,
      backgroundColor: VsColors.surfaceWhite,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        const BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
        BottomNavigationBarItem(
          icon: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: VsColors.emergencyRed,
              shape: BoxShape.circle,
            ),
            child: const Text(
              "SOS",
              style: TextStyle(
                color: VsColors.surfaceWhite,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          label: '',
        ),
        const BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Dindi'),
        const BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Lost'),
      ],
    );
  }
}
