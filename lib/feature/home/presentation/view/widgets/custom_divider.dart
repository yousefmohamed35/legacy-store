import 'package:flutter/material.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../core/utilities/theme/app_colors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.toWidth,
      height: 4.toHeight,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
