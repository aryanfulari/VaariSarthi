import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const VsCard({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.all(VsDimens.cardPadding),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: VsColors.surfaceWhite,
        borderRadius: BorderRadius.circular(VsDimens.cardRadius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x141A1A1A), // rgba(26, 26, 26, 0.08)
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: padding,
      child: child,
    );
  }
}
