import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utilities/theme/app_colors.dart';

class CustomSettingTile extends StatelessWidget {
  const CustomSettingTile({
    super.key,
    this.onTap,
    this.isTrialing,
    required this.icon,
    required this.title,
    this.subTitle,
  });

  final void Function()? onTap;
  final bool? isTrialing;
  final IconData icon;
  final String title;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      horizontalTitleGap: -5,
      contentPadding: EdgeInsets.zero,
      minTileHeight: 40,

      onTap: onTap,
      trailing: isTrialing ?? false
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.locale.locale,
                  style: context.textTheme.labelSmall,
                ),
                3.toWidth.horizontalSpace,
                const Icon(
                  Icons.keyboard_arrow_down_outlined,
                  color: Colors.black,
                  size: 30,
                ),
              ],
            )
          : null,
      leading: Icon(icon, size: 26, color: AppColors.primaryColor),
      title: Text(
        title,
        style: context.textTheme.bodyMedium?.copyWith(
          fontSize: 16.toFont,
          fontWeight: FontWeight.w500,
          color: AppColors.primaryDark,
        ),
      ),
      subtitle: subTitle == null
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //   5.toHeight.verticalSpace,
                Text(subTitle!, style: context.textTheme.labelSmall),
              ],
            ),
    );
  }
}
