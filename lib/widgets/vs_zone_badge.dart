import 'package:flutter/material.dart';
import '../theme/colors.dart';

enum ZoneStatus { within, outside, unknown }

class VsZoneBadge extends StatelessWidget {
  final ZoneStatus status;
  final String? distanceText;

  const VsZoneBadge({
    Key? key,
    required this.status,
    this.distanceText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color iconColor;
    IconData icon;
    String text;

    switch (status) {
      case ZoneStatus.within:
        bgColor = VsColors.greenContainer;
        iconColor = VsColors.forestGreen;
        icon = Icons.check_circle;
        text = "Within zone";
        break;
      case ZoneStatus.outside:
        bgColor = VsColors.goldContainer;
        iconColor = VsColors.alertGold;
        icon = Icons.warning_amber_rounded;
        text = distanceText ?? "Outside zone";
        break;
      case ZoneStatus.unknown:
      default:
        bgColor = Colors.grey.shade300;
        iconColor = Colors.grey.shade700;
        icon = Icons.location_off;
        text = "No live location";
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: iconColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
