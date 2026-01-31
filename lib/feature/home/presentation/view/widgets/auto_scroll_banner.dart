import 'dart:async';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../../core/presentation/widgets/app_cached_network_image.dart';

class AutoScrollBanner extends StatefulWidget {
  final List<String> images;

  const AutoScrollBanner({super.key, required this.images});

  @override
  State<AutoScrollBanner> createState() => _AutoScrollBannerState();
}

class _AutoScrollBannerState extends State<AutoScrollBanner> {
  late PageController _controller;
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_controller.hasClients) {
        _currentIndex++;
        if (_currentIndex == widget.images.length) {
          _currentIndex = 0;
        }

        _controller.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 400),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260.toHeight,
      child: Column(
        children: [
          SizedBox(
            height: 235.toHeight,
            child: PageView.builder(
              controller: _controller,
              itemCount: widget.images.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              itemBuilder: (_, index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  //margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        //  blurRadius: 10,
                        // offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: AppCachedNetworkImage(
                    imageUrl: widget.images[index],
                    fit: BoxFit.fill,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          /// Indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.images.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentIndex == index ? 10 : 6,
                height: _currentIndex == index ? 10 : 6,
                decoration: BoxDecoration(
                  color: _currentIndex == index
                      ? AppColors.primaryDark
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
