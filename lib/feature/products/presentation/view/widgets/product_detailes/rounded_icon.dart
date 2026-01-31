import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:flutter/material.dart';

class RoundedIcon extends StatelessWidget {
  const RoundedIcon({super.key, required this.child});

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.secondaryLight.withOpacity(0.5), // شفافية
      ),
      child: child,
    );
  }
}
