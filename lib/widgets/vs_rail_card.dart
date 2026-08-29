import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsRailCard extends StatelessWidget {
  final Widget child;
  final Color railColor;
  final EdgeInsetsGeometry padding;

  const VsRailCard({
    Key? key,
    required this.child,
    required this.railColor,
    this.padding = const EdgeInsets.all(VsDimens.cardPadding),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: VsColors.surfaceWhite,
        borderRadius: BorderRadius.circular(VsDimens.cardRadius),
        boxShadow: [
          BoxShadow(
            color: VsColors.ink.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 6.0,
              color: railColor,
            ),
            Expanded(
              child: Padding(
                padding: padding,
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
