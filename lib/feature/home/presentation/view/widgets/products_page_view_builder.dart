import 'dart:async';
import 'package:flutter/material.dart';
import '../../../data/models/product_model/product_model.dart';
import 'product_card.dart';
import 'product_card/dots_indicator.dart';

class ProductsPageViewBuilder extends StatefulWidget {
  const ProductsPageViewBuilder({super.key, required this.products});

  final ProductModel products;

  @override
  State<ProductsPageViewBuilder> createState() =>
      _ProductsPageViewBuilderState();
}

class _ProductsPageViewBuilderState extends State<ProductsPageViewBuilder> {
  late final PageController _pageController;
  late Timer _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1);

    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentIndex < widget.products.data!.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }

      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.products.data!.length,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            itemBuilder: (context, index) {
              return ProductCard(product: widget.products.data![index]);
            },
          ),
        ),

        DotsIndicator(
          count: widget.products.data!.length,
          currentIndex: _currentIndex,
        ),
      ],
    );
  }
}
