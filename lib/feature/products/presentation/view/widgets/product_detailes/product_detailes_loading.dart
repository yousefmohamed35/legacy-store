import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ProductDetailesLoading extends StatelessWidget {
  const ProductDetailesLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 370,
            width: double.infinity,
            color: Colors.grey.shade300,
          ),
          10.toHeight.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 20,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade300,
                ),
              ),
            ],
          ),
          20.toHeight.verticalSpace,
          Container(
            width: 100.toWidth,
            height: 10.toHeight,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
          Container(
            width: 80.toWidth,
            height: 10.toHeight,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 100.toWidth,
                height: 10.toHeight,
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 10.toWidth,
                        height: 10.toHeight,
                        color: Colors.white,
                      ),
                      10.toWidth.horizontalSpace,
                      Container(
                        width: 10.toWidth,
                        height: 10.toHeight,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Container(
            width: 80.toWidth,
            height: 10.toHeight,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
          Container(
            width: double.infinity,
            height: 5.toHeight,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
          ),
          Container(
            width: double.infinity,
            height: 5.toHeight,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
          ),
          Container(
            width: double.infinity,
            height: 5.toHeight,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: 50,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
              10.toWidth.horizontalSpace,
              Expanded(
                child: Container(
                  height: 50,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
            ],
          ),
          10.toHeight.verticalSpace,
        ],
      ),
    );
  }
}
