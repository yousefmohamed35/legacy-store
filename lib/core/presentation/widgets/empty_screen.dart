import 'package:legacy_store/core/constants/assets.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/buttons/app_button.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyScreen extends StatelessWidget {
  const EmptyScreen({super.key, this.message, this.onPressed});
  final void Function()? onPressed;
  final String? message;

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
            color: Colors.transparent,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(Assets.assetsLottieEmptyCart),
                  Text(
                    message ?? '',
                    style: context.textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10.toHeight),
                  if (onPressed != null)
                    AppButton(
                      label: 'تسوق',
                      onPressed: () {},
                      width: double.infinity,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
