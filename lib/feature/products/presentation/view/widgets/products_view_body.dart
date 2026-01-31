import 'dart:async';

import 'package:legacy_store/core/constants/assets.dart';
import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/core/presentation/widgets/empty_screen.dart';
import 'package:legacy_store/core/presentation/widgets/error_screen.dart';
import 'package:legacy_store/core/presentation/widgets/text_fields/main_search_field.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../manager/products_cubit/products_cubit.dart';
import 'product_item_card.dart';

class ProductsViewBody extends StatefulWidget {
  const ProductsViewBody({super.key, required this.productsSource, this.id});

  final ProductsSource productsSource;
  final int? id;

  @override
  State<ProductsViewBody> createState() => _ProductsViewBodyState();
}

class _ProductsViewBodyState extends State<ProductsViewBody> {
  late final ScrollController _scrollController;
  late final TextEditingController _searchController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _searchController = TextEditingController();
  }

  void _onScroll() {
    final cubit = context.read<ProductsCubit>();

    if (cubit.isFetching) return;

    cubit.state.maybeWhen(
      success: (data, hasMore) {
        if (_scrollController.position.pixels >=
                _scrollController.position.maxScrollExtent - 200 &&
            hasMore) {
          cubit.getProducts(
            productsSource: widget.productsSource,
            id:
                widget.productsSource == ProductsSource.category ||
                    widget.productsSource == ProductsSource.related
                ? widget.id
                : null,
            loadMore: true,
            search: _searchController.text.isEmpty
                ? null
                : _searchController.text,
          );
        }
      },
      orElse: () {},
    );
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<ProductsCubit>().getProducts(
        productsSource: ProductsSource.search,
        search: value.isEmpty ? null : value,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          if (widget.productsSource == ProductsSource.search) ...[
            SliverToBoxAdapter(
              child: MainSearchField(
                controller: _searchController,
                hasFilter: false,
                onChange: _onSearchChanged,
              ),
            ),
            SliverToBoxAdapter(child: 20.toHeight.verticalSpace),
          ],

          // Products list
          BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () {
                  return SliverFillRemaining(
                    child: Center(
                      child: Lottie.asset(Assets.assetsLottieFootballAnimation),
                    ),
                  );
                },

                // Success state
                success: (data, hasMore) {
                  if (data.isEmpty) {
                    return SliverFillRemaining(
                      child: EmptyScreen(message: 'لا يوجد منتجات'),
                    );
                  }

                  final cubit = context.read<ProductsCubit>();
                  final isLoadingMore = cubit.isFetching && hasMore;

                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index == data.length) {
                          if (isLoadingMore) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          return const SizedBox.shrink();
                        }

                        return Column(
                          children: [
                            ProductItemCard(product: data[index]),
                            Divider(),
                          ],
                        );
                      },
                      childCount: data.length + 1, // +1 عشان الـ loader
                    ),
                  );
                },

                // Failed state
                failed: (message) {
                  return SliverFillRemaining(
                    child: ErrorScreen(
                      message: message,
                      onPressed: () {
                        context.read<ProductsCubit>().getProducts(
                          productsSource: widget.productsSource,
                          search: _searchController.text.isEmpty
                              ? null
                              : _searchController.text,
                        );
                      },
                    ),
                  );
                },

                // Initial state
                orElse: () =>
                    const SliverFillRemaining(child: SizedBox.shrink()),
              );
            },
          ),
        ],
      ),
    );
  }
}
