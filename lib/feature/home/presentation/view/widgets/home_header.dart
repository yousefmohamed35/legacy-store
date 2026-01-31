import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import '../../../../../core/constants/assets.dart';
import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/presentation/widgets/cart_count_widget.dart';
import '../../../../../core/services/navigation/app_router.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              context.pushRoute(
                ProductsViewRoute(productsSource: ProductsSource.search),
              );
            },
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.search, color: AppColors.primaryColor),
            ),
          ),
          Image.asset(Assets.assetsImageLegacy, width: 100, height: 40),
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: CartCountWidget(
              onTap: () => context.pushRoute(const CartViewRoute()),
            ),
          ),
        ],
      ),
    );
  }
}
