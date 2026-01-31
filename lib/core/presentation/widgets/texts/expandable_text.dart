import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import '../../../../../generated/l10n.dart';
import '../../../utilities/theme/app_colors.dart';

class ExpandableText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  const ExpandableText({required this.text, super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: S.current.locale == 'ar'
          ? AlignmentGeometry.centerRight
          : AlignmentGeometry.centerLeft,
      child: ReadMoreText(
        '$text ',
        trimLines: 3,
        colorClickableText: AppColors.primaryColor,
        trimMode: TrimMode.Line,
        trimCollapsedText: context.locale.more,
        trimExpandedText: context.locale.less,
        moreStyle: context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: context.primaryColor,
        ),
        style:
            style ??
            context.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 18.toFont,
              inherit: true,
            ),
      ),
    );
  }
}
