import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/presentation/widgets/app_cached_network_image.dart';
import 'discount_badge.dart';
import 'dots_indicator.dart';

class ProductImageSlider extends StatefulWidget {
  final List<String> photos;
  final num discount;

  const ProductImageSlider({
    super.key,
    required this.photos,
    required this.discount,
  });

  @override
  State<ProductImageSlider> createState() => _ProductImageSliderState();
}

class _ProductImageSliderState extends State<ProductImageSlider> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(
            height: 160.h,
            width: double.infinity,
            child: PageView.builder(
              itemCount: widget.photos.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              itemBuilder: (context, index) {
                return AppCachedNetworkImage(
                  imageUrl: widget.photos[index],
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          if (widget.discount > 0) DiscountBadge(discount: widget.discount),
          if (widget.photos.length > 1)
            Positioned(
              bottom: 8,
              child: DotsIndicator(
                count: widget.photos.length,
                currentIndex: _currentIndex,
              ),
            ),
        ],
      ),
    );
  }
}
