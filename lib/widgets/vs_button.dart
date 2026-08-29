import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const VsPrimaryButton({
    Key? key,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: VsDimens.buttonHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: VsColors.terracotta,
          foregroundColor: VsColors.surfaceWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VsDimens.buttonHeight / 2),
          ),
        ),
        onPressed: onPressed,
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class VsEmergencyButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const VsEmergencyButton({
    Key? key,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: VsDimens.sosButton, // 88.0
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: VsColors.emergencyRed,
          foregroundColor: VsColors.surfaceWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VsDimens.sosButton / 2),
          ),
        ),
        onPressed: onPressed,
        child: Text(label, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
