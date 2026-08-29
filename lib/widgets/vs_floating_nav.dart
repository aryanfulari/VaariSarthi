import 'package:flutter/material.dart';

import '../theme/colors.dart';

class VsFloatingNav extends StatelessWidget {
  const VsFloatingNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = <({IconData icon, String label})>[
    (icon: Icons.home_rounded, label: 'Home'),
    (icon: Icons.map_rounded, label: 'Map'),
    (icon: Icons.sos_rounded, label: 'SOS'),
    (icon: Icons.groups_rounded, label: 'Dindi'),
    (icon: Icons.search_rounded, label: 'Find'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Material(
        elevation: 12,
        shadowColor: Colors.black26,
        color: VsColors.surfaceWhite,
        borderRadius: BorderRadius.circular(32),
        child: SizedBox(
          height: 76,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final selected = index == currentIndex;
              final isSos = index == 2;
              final color = isSos
                  ? VsColors.emergencyRed
                  : selected
                      ? VsColors.terracotta
                      : VsColors.outline;
              return Semantics(
                selected: selected,
                button: true,
                label: item.label,
                child: InkResponse(
                  radius: 30,
                  onTap: () => onTap(index),
                    child: Container(
                    width: 58,
                    height: 62,
                    decoration: BoxDecoration(
                      color: selected
                          ? color.withValues(alpha: 0.12)
                          : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.icon, color: color, size: isSos ? 28 : 23),
                        const SizedBox(height: 2),
                        Text(item.label, style: TextStyle(color: color, fontSize: 11, fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
