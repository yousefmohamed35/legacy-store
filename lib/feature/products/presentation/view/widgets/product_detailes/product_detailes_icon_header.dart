import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:flutter/material.dart';
import '../../../../../../core/constants/assets.dart';
import '../../../../../../core/presentation/widgets/cart_count_widget.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';
import 'rounded_icon.dart';

class ProductDetailsIconHeader extends StatelessWidget {
  const ProductDetailsIconHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Padding(
              padding: EdgeInsets.only(
                left: context.isRtl ? 0 : 10,
                right: context.isRtl ? 10 : 0,
              ),
              child: Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
            ),
          ),
          Image.asset(Assets.assetsImageLegacy, height: 30.toHeight),
          Center(
            child: CartCountWidget(
              onTap: () => context.pushRoute(CartViewRoute()),
            ),
          ),
        ],
      ),
    );
  }
}
