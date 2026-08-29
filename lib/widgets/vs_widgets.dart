import 'package:flutter/material.dart';
import '../models/sos_event.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';
import 'vs_card.dart';

class VsRailCard extends StatelessWidget {
  final Color railColor;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const VsRailCard({
    super.key,
    required this.railColor,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return VsCard(
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 6,
              decoration: BoxDecoration(
                color: railColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(VsDimens.cardRadius),
                  bottomLeft: Radius.circular(VsDimens.cardRadius),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: padding ?? const EdgeInsets.all(VsDimens.cardPadding),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VsZoneBadge extends StatelessWidget {
  final ZoneStatus status;
  final double? distance;

  const VsZoneBadge({
    super.key,
    required this.status,
    this.distance,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    IconData icon;
    String text;

    switch (status) {
      case ZoneStatus.within:
        bgColor = VsColors.greenContainer;
        textColor = VsColors.forestGreen;
        icon = Icons.check_circle_outline;
        text = 'Within Zone';
        break;
      case ZoneStatus.outside:
        bgColor = VsColors.goldContainer;
        textColor = VsColors.alertGold;
        icon = Icons.warning_amber_rounded;
        if (distance != null) {
          if (distance! < 1000) {
            text = 'Outside • ${distance!.toStringAsFixed(0)}m';
          } else {
            text = 'Outside • ${(distance! / 1000).toStringAsFixed(1)}km';
          }
        } else {
          text = 'Outside Zone';
        }
        break;
      case ZoneStatus.unknown:
      default:
        bgColor = VsColors.outline.withOpacity(0.15);
        textColor = VsColors.inkVariant;
        icon = Icons.location_off_outlined;
        text = 'No live location';
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: textColor, size: 16),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class VsWarningBanner extends StatelessWidget {
  final String message;
  final String subtitle;
  final VoidCallback? onTap;

  const VsWarningBanner({
    super.key,
    required this.message,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return VsCard(
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 5,
              decoration: const BoxDecoration(
                color: VsColors.alertGold,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(VsDimens.cardRadius),
                  bottomLeft: Radius.circular(VsDimens.cardRadius),
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: VsColors.goldContainer,
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.warning_rounded,
                      color: VsColors.alertGold,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            message,
                            style: const TextStyle(
                              color: VsColors.ink,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: const TextStyle(
                              color: VsColors.inkVariant,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Align(
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.chevron_right,
                        color: VsColors.inkVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
