import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/extension/image_url_extension.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/home/data/models/category_model/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/services/navigation/app_router.dart';
import '../../../data/models/product_model/product_model.dart';
import '../../../data/models/sliders/sliders.dart';
import 'auto_scroll_banner.dart';
import 'category_page_view_builder.dart';
import 'header_title_text.dart';
import 'products_page_view_builder.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({
    super.key,
    required this.categories,
    required this.products,
    required this.sliders,
  });
  final CategoryModel categories;
  final ProductModel products;
  final Sliders sliders;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            if (sliders.data!.isNotEmpty && sliders.data != null) ...[
              20.toHeight.verticalSpace,
              AutoScrollBanner(
                images: sliders.data!
                    .map((images) => images.photo!.fullImageUrl)
                    .toList(),
              ),
            ],

            HeaderTitleText(
              title: 'Our Legacy Club',
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(productsSource: ProductsSource.all),
                );
              },
            ),
            8.toHeight.verticalSpace,
            CategoryPageViewBuilder(categories: categories),
            20.toHeight.verticalSpace,
            HeaderTitleText(
              title: context.locale.categories,
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(productsSource: ProductsSource.all),
                );
              },
            ),
            8.toHeight.verticalSpace,
            CategoryPageViewBuilder(categories: categories),
            20.toHeight.verticalSpace,
            HeaderTitleText(
              title: 'New Arrival',
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(productsSource: ProductsSource.all),
                );
              },
            ),
            20.toHeight.verticalSpace,
            SizedBox(
              height: 600.h,
              child: ProductsPageViewBuilder(products: products),
            ),
            30.toHeight.verticalSpace,
            HeaderTitleText(
              title: 'Best Seller',
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(productsSource: ProductsSource.all),
                );
              },
            ),
            20.toHeight.verticalSpace,
            SizedBox(
              height: 600.h,
              child: ProductsPageViewBuilder(products: products),
            ),
            30.toHeight.verticalSpace,
            HeaderTitleText(
              title: 'Featured',
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(productsSource: ProductsSource.all),
                );
              },
            ),
            20.toHeight.verticalSpace,
            SizedBox(
              height: 600.h,
              child: ProductsPageViewBuilder(products: products),
            ),
            30.toHeight.verticalSpace,
            HeaderTitleText(
              title: 'Last Pieces',
              onTap: () {
                context.pushRoute(
                  ProductsViewRoute(productsSource: ProductsSource.all),
                );
              },
            ),
            20.toHeight.verticalSpace,
            SizedBox(
              height: 600.h,
              child: ProductsPageViewBuilder(products: products),
            ),

            20.toHeight.verticalSpace,
          ],
        ),
      ),
    );
  }
}
