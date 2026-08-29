import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsWarningBanner extends StatelessWidget {
  final String text;

  const VsWarningBanner({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 12.0,
        horizontal: VsDimens.screenPadding,
      ),
      color: VsColors.goldContainer,
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: VsColors.alertGold),
          const SizedBox(width: VsDimens.elementGap),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: VsColors.alertGold,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
