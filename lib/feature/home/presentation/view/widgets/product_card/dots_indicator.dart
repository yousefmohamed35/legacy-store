import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';

class DotsIndicator extends StatelessWidget {
  const DotsIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return Row(
          children: [
            // Dot
            AnimatedContainer(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              duration: const Duration(milliseconds: 300),
              width: isActive ? 20.w : 6.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: isActive ? Colors.black : AppColors.borderGrey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        );
      }),
    );
  }
}
