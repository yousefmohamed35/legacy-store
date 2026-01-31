import 'package:legacy_store/core/constants/assets.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../utilities/theme/app_colors.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({
    super.key,
    this.message,
    this.hasBackground = false,
    this.onPressed,
    this.hasIcon = true,
  });

  final String? message;
  final bool hasBackground;
  final VoidCallback? onPressed;
  final bool hasIcon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        child: SizedBox(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            elevation: 0,
            color: hasBackground ? Colors.white : Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(Assets.assetsLottieError),
                10.toHeight.verticalSpace,
                Text(
                  context.locale.opsAnErrorOccurred,
                  style: context.textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                5.toHeight.verticalSpace,
                Text(
                  message ?? context.locale.somethingWentWrong,
                  style: context.textTheme.labelSmall!.copyWith(
                    color: AppColors.secondText,
                  ),
                  maxLines: 2,
                  softWrap: true,
                  textAlign: TextAlign.center,
                ),
                16.toHeight.verticalSpace,
                if (onPressed != null)
                  TextButton(
                    onPressed: onPressed,
                    child: Text(
                      context.locale.retry,
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ),
                // AppButton(
                //   label: context.locale.retry,
                //   width: context.screenWidth * 0.7,
                //   onPressed: onPressed,
                //   borderRadius: 28,
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
