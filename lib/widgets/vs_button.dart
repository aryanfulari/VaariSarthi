import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;

  const VsPrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget label = Text(
      text,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );

    if (icon != null) {
      label = Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          label,
        ],
      );
    }

    return SizedBox(
      height: VsDimens.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: VsColors.terracotta,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VsDimens.cardRadius),
          ),
          disabledBackgroundColor: VsColors.outline.withOpacity(0.3),
        ),
        onPressed: onPressed,
        child: label,
      ),
    );
  }
}

class VsEmergencyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;

  const VsEmergencyButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget label = Text(
      text,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );

    if (icon != null) {
      label = Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 8),
          label,
        ],
      );
    }

    return SizedBox(
      height: VsDimens.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: VsColors.emergencyRed,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: VsColors.emergencyRed.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VsDimens.cardRadius),
          ),
        ),
        onPressed: onPressed,
        child: label,
      ),
    );
  }
}
