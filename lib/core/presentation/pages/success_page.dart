import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/constants/assets.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

@RoutePage()
class SuccessPage extends StatefulWidget {
  const SuccessPage({
    super.key,
    required this.title,
    required this.onFinish,
    this.subtitle,
    this.actionWidget,
  });

  final String title;
  final String? subtitle;
  final VoidCallback onFinish;
  final Widget? actionWidget;

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2), widget.onFinish);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: context.screenHeight * .25),
                SizedBox(
                  width: context.screenWidth * 0.9,
                  child: Lottie.asset(
                    Assets.assetsLottieSuccess,
                    fit: BoxFit.fitWidth,
                    repeat: false,
                  ),
                ),
                // 16.toHeight.verticalSpace,
                Text(
                  widget.title,
                  style: context.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                16.toHeight.verticalSpace,
                if (widget.subtitle != null)
                  Text(
                    widget.subtitle!,
                    style: context.textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                if (widget.actionWidget != null) ...[
                  40.toHeight.verticalSpace,
                  widget.actionWidget!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
