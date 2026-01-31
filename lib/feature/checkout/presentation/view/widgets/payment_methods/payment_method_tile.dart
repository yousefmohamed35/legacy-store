import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/data/enums/enums.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';

class PaymentMethodTile extends StatelessWidget {
  final PaymentMethod value;
  final PaymentMethod groupValue;
  final VoidCallback onTap;
  final String title;
  final String iconPath;

  const PaymentMethodTile({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onTap,
    required this.title,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return RadioListTile<PaymentMethod>(
      value: value,
      groupValue: groupValue,
      onChanged: (_) => onTap(),
      activeColor: AppColors.primaryColor,
      title: Row(
        children: [
          SvgPicture.asset(iconPath, width: 24.w),
          12.toWidth.horizontalSpace,
          Text(title, style: context.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
