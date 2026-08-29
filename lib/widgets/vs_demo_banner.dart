import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsDemoBanner extends StatelessWidget {
  final String text;

  const VsDemoBanner({
    Key? key,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: VsDimens.screenPadding,
      ),
      color: VsColors.inkVariant,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "DEMO",
            style: TextStyle(
              color: VsColors.surfaceWhite,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(width: VsDimens.elementGap),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: VsColors.surfaceWhite,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
