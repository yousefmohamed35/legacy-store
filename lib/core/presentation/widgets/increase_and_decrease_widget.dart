import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:flutter/material.dart';

class IncreaseAndDecreaseWidget extends StatelessWidget {
  const IncreaseAndDecreaseWidget({super.key, this.onTap, required this.icon});
  final void Function()? onTap;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.secondaryDark),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}
