import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';
import '../../../../../home/data/models/product_model/product_datum.dart';

class RelatedProductCard extends StatelessWidget {
  const RelatedProductCard({super.key, required this.data});
  final ProductDatum data;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.toWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: AppCachedNetworkImage(
              imageUrl: data.thumbnailImage!,
              height: 160.toHeight,
              width: 160.toWidth,
              fit: BoxFit.fill,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name!,
                  maxLines: 2,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    color: AppColors.textGray,
                  ),
                ),
                4.toHeight.verticalSpace,
                Text(
                  '${data.basePrice! - (data.discount ?? 0)}EGP',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: 16,
                    color: AppColors.secondaryDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
