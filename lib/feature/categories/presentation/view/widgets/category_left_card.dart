import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../home/data/models/category_model/category_datum.dart';

class CategoryLeftCard extends StatelessWidget {
  const CategoryLeftCard({
    super.key,
    required this.gradient,
    required this.category,
  });

  final LinearGradient gradient;
  final CategoryDatum category;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110.toHeight,
      margin: EdgeInsets.only(left: 16, right: 16, bottom: 16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          16.toWidth.horizontalSpace,
          ClipRRect(
            child: AppCachedNetworkImage(
              imageUrl: category.banner!,
              width: 60,
              fit: BoxFit.cover,
            ),
          ),
          10.toWidth.horizontalSpace,

          /// NAME
          Expanded(
            child: Text(
              category.name!,
              style: context.textTheme.titleMedium!.copyWith(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          /// GLASS BUTTON
          Container(
            width: 60,
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.25),
              borderRadius: BorderRadius.horizontal(
                right: context.isRtl ? Radius.circular(60) : Radius.zero,
                left: context.isRtl ? Radius.zero : Radius.circular(60),
              ),
            ),
            child: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
