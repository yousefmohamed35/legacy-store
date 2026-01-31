import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/services/navigation/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../feature/cart/presentation/view/cart_view_page.dart';
import '../../../feature/categories/presentation/view/categories_view_page.dart';
import '../../../feature/categories/presentation/view/sub_categories_view_page.dart';
import '../../../feature/checkout/data/models/checkout_response_model/checkout_response_model.dart';
import '../../../feature/checkout/presentation/view/checkout_view_page.dart';
import '../../../feature/contact_us/presentation/view/contact_us_view_page.dart';
import '../../../feature/home/presentation/view/home_view_page.dart';
import '../../../feature/payment/payment_view_page.dart';
import '../../../feature/products/presentation/view/product_details_view_page.dart';
import '../../../feature/products/presentation/view/products_view_page.dart';
import '../../../feature/reciept/presentation/view/reciept_view_page.dart';
import '../../../feature/settings/presentation/view/settings_view_page.dart';
import '../../../feature/splash/presentation/view/splash_view_page.dart';
import '../../../feature/subscribe/presentation/view/subscription_view_page.dart';
import '../../../layouts/home_layout/presentation/view/home_base_page.dart';
import '../../data/enums/enums.dart';
import '../../presentation/pages/success_page.dart';
import '../../presentation/widgets/zoom_detailes_image_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
@Singleton()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();
  @override
  final List<AutoRoute> routes = [
    AutoRoute(page: SplashViewRoute.page, path: AppRoutes.splashRoute),
    CustomRoute(
      page: HomeBaseRoute.page,
      path: AppRoutes.homeBaseRoute,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      duration: Duration(milliseconds: 600),
      children: [
        AutoRoute(page: HomeViewRoute.page, path: AppRoutes.homeViewRoute),
        AutoRoute(
          page: CategoriesViewRoute.page,
          path: AppRoutes.categoriesViewRoute,
        ),
        AutoRoute(
          page: SettingsViewRoute.page,
          path: AppRoutes.settingsViewRoute,
        ),
      ],
    ),
    AutoRoute(page: ProductsViewRoute.page, path: AppRoutes.productsViewRoute),
    AutoRoute(
      page: ProductDetailsViewRoute.page,
      path: AppRoutes.productDetailsViewRoute,
    ),
    AutoRoute(
      page: SubCategoriesViewRoute.page,
      path: AppRoutes.subCategoriesViewRoute,
    ),
    AutoRoute(page: CartViewRoute.page, path: AppRoutes.cartViewRoute),
    AutoRoute(page: CheckoutViewRoute.page, path: AppRoutes.checkoutViewRoute),
    AutoRoute(page: SuccessRoute.page, path: AppRoutes.successRoute),
    AutoRoute(
      page: ContactUsViewRoute.page,
      path: AppRoutes.contactUsViewRoute,
    ),
    AutoRoute(
      page: SubscriptionViewRoute.page,
      path: AppRoutes.subscriptionViewRoute,
    ),
    AutoRoute(page: RecieptViewRoute.page, path: AppRoutes.recieptViewRoute),
    AutoRoute(
      page: ZoomDetailImageRoute.page,
      path: AppRoutes.zoomDetailsImageRoute,
    ),
  ];
}

extension PushAndPopAll on StackRouter {
  Future<T?> pushAndPopAll<T extends Object?>(PageRouteInfo route) {
    popUntil((r) => false);
    return push(route);
  }
}
