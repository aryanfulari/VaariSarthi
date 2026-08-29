import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsDemoBanner extends StatelessWidget {
  final String text;

  const VsDemoBanner({
    super.key,
    this.text =
        "DEMO: This screen uses simulated local triggers. No live server is connected.",
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      color: VsColors.ink.withOpacity(0.05),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: VsColors.inkVariant,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.labelSmall?.copyWith(
                color: VsColors.inkVariant,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
