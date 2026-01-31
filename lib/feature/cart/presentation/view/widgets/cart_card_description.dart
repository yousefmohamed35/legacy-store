import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utilities/theme/app_colors.dart';
import '../../../data/models/cart_product_model/cart_product_datum.dart';

class CartCardDescription extends StatelessWidget {
  const CartCardDescription({super.key, required this.cartProduct});
  final CartProductDatum cartProduct;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          cartProduct.product!.name!,
          style: context.textTheme.bodyMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        5.toHeight.verticalSpace,
        Text(
          'المقاس: ${cartProduct.variation!} ',
          style: context.textTheme.labelSmall?.copyWith(
            color: AppColors.secondText,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        30.toHeight.verticalSpace,
        Text('${cartProduct.price} جنيه', style: context.textTheme.bodyMedium),
      ],
    );
  }
}
