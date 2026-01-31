import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/app_cached_network_image.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ImagesViewerPageView extends StatefulWidget {
  const ImagesViewerPageView({
    super.key,
    required this.images,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
    required this.height,
  });

  final List<String> images;
  final EdgeInsets padding;
  final double? height;

  @override
  State<ImagesViewerPageView> createState() => _ImagesViewerPageViewState();
}

class _ImagesViewerPageViewState extends State<ImagesViewerPageView> {
  late final PageController _controller;

  @override
  void initState() {
    _controller = PageController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            itemCount: widget.images.length,
            controller: _controller,
            itemBuilder: (_, index) => Container(
              height: widget.height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppCachedNetworkImage(
                imageUrl: widget.images[index],
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        if (widget.images.length > 1) ...[
          10.toHeight.verticalSpace,
          SmoothPageIndicator(
            controller: _controller,
            count: widget.images.length,
            effect: WormEffect(
              radius: 8,
              activeDotColor: context.primaryColor,
              dotHeight: 10,
              dotWidth: 10,
            ),
          ),
        ],
      ],
    );
  }
}
