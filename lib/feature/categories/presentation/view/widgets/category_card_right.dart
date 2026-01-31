import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../home/data/models/category_model/category_datum.dart';

class CategoryCardRight extends StatelessWidget {
  const CategoryCardRight({
    super.key,
    required this.category,
    required this.gradient,
  });
  final CategoryDatum category;
  final LinearGradient gradient;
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
          Container(
            width: 60,
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.25),
              borderRadius: BorderRadius.horizontal(
                left: context.isRtl ? Radius.circular(60) : Radius.zero,
                right: context.isRtl ? Radius.zero : Radius.circular(60),
              ),
            ),
            child: const Icon(Icons.arrow_back_ios, color: Colors.white),
          ),
          10.toWidth.horizontalSpace,
          Expanded(
            child: Text(
              category.name!,
              textAlign: context.isRtl ? TextAlign.left : TextAlign.right,
              style: context.textTheme.titleMedium!.copyWith(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          10.toWidth.horizontalSpace,
          ClipRRect(
            child: AppCachedNetworkImage(
              imageUrl: category.banner!,
              width: 60,
              fit: BoxFit.cover,
            ),
          ),
          16.toWidth.horizontalSpace,
        ],
      ),
    );
  }
}
