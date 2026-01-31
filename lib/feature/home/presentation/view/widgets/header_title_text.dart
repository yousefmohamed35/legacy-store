import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'custom_divider.dart';

class HeaderTitleText extends StatelessWidget {
  const HeaderTitleText({super.key, required this.title, this.onTap});
  final String title;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: context.textTheme.titleSmall?.copyWith(
              fontSize: 26.toFont,
              fontWeight: FontWeight.w500,
            ),
          ),
          5.toHeight.verticalSpace,
          CustomDivider(),
        ],
      ),
    );
  }
}
