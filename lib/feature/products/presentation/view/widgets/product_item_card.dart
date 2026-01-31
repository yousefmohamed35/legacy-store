import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/presentation/widgets/app_cached_network_image.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:legacy_store/feature/home/data/models/product_model/product_datum.dart';
import 'package:flutter/material.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItemCard extends StatelessWidget {
  const ProductItemCard({super.key, required this.product});
  final ProductDatum product;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushRoute(ProductDetailsViewRoute(id: product.id!));
      },
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              AppCachedNetworkImage(
                imageUrl: product.thumbnailImage!,
                height: 130.toHeight,
                width: 120.toWidth,
                fit: BoxFit.fill,
              ),
              12.toWidth.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              '${product.basePrice! - (product.discount ?? 0)} EGP',
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontSize: 16,
                              ),
                            ),
                            5.toHeight.verticalSpace,
                            if (product.discount != null &&
                                product.discount! > 0)
                              Text(
                                '${product.basePrice!} جنيه',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  fontSize: 14,
                                  decoration: TextDecoration.lineThrough,
                                  color: AppColors.secondText,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                    // 4.toHeight.verticalSpace,
                    Text(
                      product.name!,
                      style: context.textTheme.labelSmall?.copyWith(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
