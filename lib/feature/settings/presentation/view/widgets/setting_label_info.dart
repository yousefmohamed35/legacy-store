import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utilities/theme/app_colors.dart';
import 'custom_setting_tile.dart';

class SettingLabelInfo extends StatelessWidget {
  const SettingLabelInfo({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
    this.isTrialing,
    this.subTitle,
  });
  final String title;
  final IconData icon;
  final void Function()? onTap;
  final bool? isTrialing;
  final String? subTitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryColor, width: 1.5.w),
      ),
      child: CustomSettingTile(
        onTap: onTap,
        isTrialing: isTrialing,
        icon: icon,
        title: title,
        subTitle: subTitle,
      ),
    );
  }
}
