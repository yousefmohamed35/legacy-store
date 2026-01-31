import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../../core/utilities/theme/app_colors.dart';
import '../../../../data/models/product_model/product_datum.dart';

class PriceRow extends StatelessWidget {
  final ProductDatum product;

  const PriceRow({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final discountedPrice = product.basePrice! - (product.discount ?? 0);

    return Row(
      children: [
        Text(
          "$discountedPrice EGP",
          style: context.textTheme.bodyMedium?.copyWith(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 14.toFont,
          ),
        ),
        if (product.discount != null && product.discount! > 0) ...[
          2.horizontalSpace,
          Text(
            "${product.basePrice} EGP",
            style: context.textTheme.bodySmall?.copyWith(
              color: Colors.grey,
              decoration: TextDecoration.lineThrough,
              fontSize: 12.toFont,
            ),
          ),
        ],
      ],
    );
  }
}
