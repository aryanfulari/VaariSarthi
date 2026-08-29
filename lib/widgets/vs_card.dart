import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';

class VsCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const VsCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: VsColors.surfaceWhite,
        borderRadius: BorderRadius.circular(VsDimens.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(VsDimens.cardRadius),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(VsDimens.cardPadding),
            child: child,
          ),
        ),
      ),
    );
  }
}
