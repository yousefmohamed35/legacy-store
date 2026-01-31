import 'package:auto_size_text/auto_size_text.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/data/enums/enums.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';

class InfoStepWidget extends StatelessWidget {
  const InfoStepWidget({super.key, required this.title, required this.status});

  final String title;
  final StepStatus status;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AutoSizeText(
          title,
          style: context.textTheme.labelSmall?.copyWith(
            fontSize: 12.toFont,
            color: _stepTextColor(),
            fontWeight: status == StepStatus.ideal
                ? FontWeight.w400
                : FontWeight.w500,
          ),
        ),
        SizedBox(height: 10.toHeight),
        Container(
          height: 8.toHeight,
          width: double.infinity,
          // clipBehavior: Clip.antiAliasWithSaveLayer,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _stepColor(),
          ),
        ),
      ],
    );
  }

  Color _stepColor() {
    switch (status) {
      case StepStatus.ideal:
        return AppColors.borderGrey;
      case StepStatus.selected:
        return AppColors.primaryColor;
      case StepStatus.completed:
        return AppColors.successColor;
    }
  }

  Color _stepTextColor() {
    switch (status) {
      case StepStatus.ideal:
        return AppColors.secondText;
      case StepStatus.selected:
        return AppColors.primaryColor;
      case StepStatus.completed:
        return AppColors.successColor;
    }
  }
}
