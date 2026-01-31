import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/home/data/models/product_model/product_datum.dart';
import '../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../../core/utilities/theme/app_colors.dart';
import 'product_card/Item_size_widget.dart';
import 'product_card/action_row.dart';

class ProductCard extends StatelessWidget {
  final ProductDatum product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            AppCachedNetworkImage(
              imageUrl: product.thumbnailImage!,
              height: 400.h,
            ),
            ActionRow(product: product),
          ],
        ),
        20.toHeight.verticalSpace,
        Text(
          'AlAhly ',
          style: context.textTheme.labelSmall?.copyWith(
            fontSize: 14.toFont,
            letterSpacing: 1.2,
            color: AppColors.textGray,
          ),
        ),
        8.toHeight.verticalSpace,
        ItemSizeWidget(),
        8.toHeight.verticalSpace,
        Text(product.name!, style: context.textTheme.labelSmall),
        8.toHeight.verticalSpace,
        Text(
          '${product.basePrice}EGP',
          style: context.textTheme.bodyMedium?.copyWith(
            fontSize: 22.toFont,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  // void _openDetails(BuildContext context) {
  //   context.pushRoute(ProductDetailsViewRoute(id: product.id!));
  // }
}
