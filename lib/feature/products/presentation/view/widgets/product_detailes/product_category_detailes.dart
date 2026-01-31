import 'package:flutter/material.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/extension/image_url_extension.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';
import '../../../../data/models/product_detailes_model/product_detailes_category.dart';

class ProductCategoryDetailesWidget extends StatelessWidget {
  const ProductCategoryDetailesWidget({super.key, required this.category});
  final ProductDetailesCategory category;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          category.name!,
          style: context.textTheme.titleMedium?.copyWith(
            fontSize: 14.toFont,
            color: AppColors.secondText,
          ),
        ),
        AppCachedNetworkImage(
          imageUrl: category.icon.toString().fullImageUrl,
          height: 40.toHeight,
          width: 40.toWidth,
        ),
      ],
    );
  }
}
