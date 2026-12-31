import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radii.dart';

/// Teal focus treatment for keyboard and accessibility navigation.
class AppFocusRing extends StatelessWidget {
  const AppFocusRing({
    super.key,
    required this.child,
    this.borderRadius = AppRadii.md,
  });

  final Widget child;
  final double borderRadius;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: AppColors.secondary, width: 2),
      boxShadow: const [BoxShadow(color: Color(0x3312A89D), spreadRadius: 2)],
    ),
    child: child,
  );
}
