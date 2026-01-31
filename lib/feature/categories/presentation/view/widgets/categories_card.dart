import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/constants/assets.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/app_cached_network_image.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/feature/home/data/models/category_model/category_datum.dart';
import 'package:flutter/material.dart';
import '../../../../../core/data/enums/enums.dart';

class CategoriesCard extends StatelessWidget {
  const CategoriesCard({
    super.key,
    required this.category,
    required this.gradient,
    required this.isLeft,
  });

  final CategoryDatum category;
  final LinearGradient gradient;
  final bool isLeft;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushRoute(
          ProductsViewRoute(
            productsSource: ProductsSource.category,
            id: category.id,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.all(16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(Assets.assetsImageLegacy),
            opacity: 0.1,

            scale: 0.2,
          ),
        ),
        child: Column(
          children: [
            AppCachedNetworkImage(imageUrl: category.banner!, height: 140),
            Text(
              category.name!,
              style: context.textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
