import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:legacy_store/core/extension/context.dart';

import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../../core/services/navigation/app_router.dart';
import '../../../../../core/utilities/theme/app_colors.dart';
import '../../../data/models/category_model/category_model.dart';

class CategoryPageViewBuilder extends StatefulWidget {
  const CategoryPageViewBuilder({super.key, required this.categories});

  final CategoryModel categories;

  @override
  State<CategoryPageViewBuilder> createState() =>
      _CategoryPageViewBuilderState();
}

class _CategoryPageViewBuilderState extends State<CategoryPageViewBuilder> {
  late final PageController _pageController;
  int _currentIndex = 0;
  bool _isForward = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.5);
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      final length = widget.categories.data?.length ?? 0;
      if (!_pageController.hasClients || length == 0) return;

      if (_isForward) {
        _currentIndex++;
        if (_currentIndex >= length - 1) {
          _isForward = false;
        }
      } else {
        _currentIndex--;
        if (_currentIndex <= 0) {
          _isForward = true;
        }
      }

      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: PageView.builder(
        controller: _pageController,
        itemCount: widget.categories.data?.length ?? 0,
        itemBuilder: (context, index) {
          return Center(
            child: InkWell(
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(
                    productsSource: ProductsSource.category,
                    id: widget.categories.data![index].id!,
                  ),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppCachedNetworkImage(
                    imageUrl: widget.categories.data![index].banner!,
                    height: 120,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.categories.data![index].name!,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
