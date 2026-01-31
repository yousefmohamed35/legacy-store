// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CartViewPage]
class CartViewRoute extends PageRouteInfo<void> {
  const CartViewRoute({List<PageRouteInfo>? children})
    : super(CartViewRoute.name, initialChildren: children);

  static const String name = 'CartViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CartViewPage();
    },
  );
}

/// generated route for
/// [CategoriesViewPage]
class CategoriesViewRoute extends PageRouteInfo<void> {
  const CategoriesViewRoute({List<PageRouteInfo>? children})
    : super(CategoriesViewRoute.name, initialChildren: children);

  static const String name = 'CategoriesViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CategoriesViewPage();
    },
  );
}

/// generated route for
/// [CheckoutViewPage]
class CheckoutViewRoute extends PageRouteInfo<CheckoutViewRouteArgs> {
  CheckoutViewRoute({
    Key? key,
    required double totalAmount,
    required double discount,
    List<PageRouteInfo>? children,
  }) : super(
         CheckoutViewRoute.name,
         args: CheckoutViewRouteArgs(
           key: key,
           totalAmount: totalAmount,
           discount: discount,
         ),
         initialChildren: children,
       );

  static const String name = 'CheckoutViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CheckoutViewRouteArgs>();
      return CheckoutViewPage(
        key: args.key,
        totalAmount: args.totalAmount,
        discount: args.discount,
      );
    },
  );
}

class CheckoutViewRouteArgs {
  const CheckoutViewRouteArgs({
    this.key,
    required this.totalAmount,
    required this.discount,
  });

  final Key? key;

  final double totalAmount;

  final double discount;

  @override
  String toString() {
    return 'CheckoutViewRouteArgs{key: $key, totalAmount: $totalAmount, discount: $discount}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CheckoutViewRouteArgs) return false;
    return key == other.key &&
        totalAmount == other.totalAmount &&
        discount == other.discount;
  }

  @override
  int get hashCode => key.hashCode ^ totalAmount.hashCode ^ discount.hashCode;
}

/// generated route for
/// [ContactUsViewPage]
class ContactUsViewRoute extends PageRouteInfo<void> {
  const ContactUsViewRoute({List<PageRouteInfo>? children})
    : super(ContactUsViewRoute.name, initialChildren: children);

  static const String name = 'ContactUsViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ContactUsViewPage();
    },
  );
}

/// generated route for
/// [HomeBasePage]
class HomeBaseRoute extends PageRouteInfo<void> {
  const HomeBaseRoute({List<PageRouteInfo>? children})
    : super(HomeBaseRoute.name, initialChildren: children);

  static const String name = 'HomeBaseRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeBasePage();
    },
  );
}

/// generated route for
/// [HomeViewPage]
class HomeViewRoute extends PageRouteInfo<void> {
  const HomeViewRoute({List<PageRouteInfo>? children})
    : super(HomeViewRoute.name, initialChildren: children);

  static const String name = 'HomeViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeViewPage();
    },
  );
}

/// generated route for
/// [PaymentViewPage]
class PaymentViewRoute extends PageRouteInfo<void> {
  const PaymentViewRoute({List<PageRouteInfo>? children})
    : super(PaymentViewRoute.name, initialChildren: children);

  static const String name = 'PaymentViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentViewPage();
    },
  );
}

/// generated route for
/// [ProductDetailsViewPage]
class ProductDetailsViewRoute
    extends PageRouteInfo<ProductDetailsViewRouteArgs> {
  ProductDetailsViewRoute({
    Key? key,
    required int id,
    List<PageRouteInfo>? children,
  }) : super(
         ProductDetailsViewRoute.name,
         args: ProductDetailsViewRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'ProductDetailsViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailsViewRouteArgs>();
      return ProductDetailsViewPage(key: args.key, id: args.id);
    },
  );
}

class ProductDetailsViewRouteArgs {
  const ProductDetailsViewRouteArgs({this.key, required this.id});

  final Key? key;

  final int id;

  @override
  String toString() {
    return 'ProductDetailsViewRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductDetailsViewRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [ProductsViewPage]
class ProductsViewRoute extends PageRouteInfo<ProductsViewRouteArgs> {
  ProductsViewRoute({
    Key? key,
    required ProductsSource productsSource,
    int? id,
    List<PageRouteInfo>? children,
  }) : super(
         ProductsViewRoute.name,
         args: ProductsViewRouteArgs(
           key: key,
           productsSource: productsSource,
           id: id,
         ),
         initialChildren: children,
       );

  static const String name = 'ProductsViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductsViewRouteArgs>();
      return ProductsViewPage(
        key: args.key,
        productsSource: args.productsSource,
        id: args.id,
      );
    },
  );
}

class ProductsViewRouteArgs {
  const ProductsViewRouteArgs({
    this.key,
    required this.productsSource,
    this.id,
  });

  final Key? key;

  final ProductsSource productsSource;

  final int? id;

  @override
  String toString() {
    return 'ProductsViewRouteArgs{key: $key, productsSource: $productsSource, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductsViewRouteArgs) return false;
    return key == other.key &&
        productsSource == other.productsSource &&
        id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ productsSource.hashCode ^ id.hashCode;
}

/// generated route for
/// [RecieptViewPage]
class RecieptViewRoute extends PageRouteInfo<RecieptViewRouteArgs> {
  RecieptViewRoute({
    Key? key,
    required CheckoutResponseModel checkoutResponse,
    List<PageRouteInfo>? children,
  }) : super(
         RecieptViewRoute.name,
         args: RecieptViewRouteArgs(
           key: key,
           checkoutResponse: checkoutResponse,
         ),
         initialChildren: children,
       );

  static const String name = 'RecieptViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<RecieptViewRouteArgs>();
      return RecieptViewPage(
        key: args.key,
        checkoutResponse: args.checkoutResponse,
      );
    },
  );
}

class RecieptViewRouteArgs {
  const RecieptViewRouteArgs({this.key, required this.checkoutResponse});

  final Key? key;

  final CheckoutResponseModel checkoutResponse;

  @override
  String toString() {
    return 'RecieptViewRouteArgs{key: $key, checkoutResponse: $checkoutResponse}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RecieptViewRouteArgs) return false;
    return key == other.key && checkoutResponse == other.checkoutResponse;
  }

  @override
  int get hashCode => key.hashCode ^ checkoutResponse.hashCode;
}

/// generated route for
/// [SettingsViewPage]
class SettingsViewRoute extends PageRouteInfo<void> {
  const SettingsViewRoute({List<PageRouteInfo>? children})
    : super(SettingsViewRoute.name, initialChildren: children);

  static const String name = 'SettingsViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsViewPage();
    },
  );
}

/// generated route for
/// [SplashViewPage]
class SplashViewRoute extends PageRouteInfo<void> {
  const SplashViewRoute({List<PageRouteInfo>? children})
    : super(SplashViewRoute.name, initialChildren: children);

  static const String name = 'SplashViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashViewPage();
    },
  );
}

/// generated route for
/// [SubCategoriesViewPage]
class SubCategoriesViewRoute extends PageRouteInfo<void> {
  const SubCategoriesViewRoute({List<PageRouteInfo>? children})
    : super(SubCategoriesViewRoute.name, initialChildren: children);

  static const String name = 'SubCategoriesViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SubCategoriesViewPage();
    },
  );
}

/// generated route for
/// [SubscriptionViewPage]
class SubscriptionViewRoute extends PageRouteInfo<void> {
  const SubscriptionViewRoute({List<PageRouteInfo>? children})
    : super(SubscriptionViewRoute.name, initialChildren: children);

  static const String name = 'SubscriptionViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SubscriptionViewPage();
    },
  );
}

/// generated route for
/// [SuccessPage]
class SuccessRoute extends PageRouteInfo<SuccessRouteArgs> {
  SuccessRoute({
    Key? key,
    required String title,
    required VoidCallback onFinish,
    String? subtitle,
    Widget? actionWidget,
    List<PageRouteInfo>? children,
  }) : super(
         SuccessRoute.name,
         args: SuccessRouteArgs(
           key: key,
           title: title,
           onFinish: onFinish,
           subtitle: subtitle,
           actionWidget: actionWidget,
         ),
         initialChildren: children,
       );

  static const String name = 'SuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SuccessRouteArgs>();
      return SuccessPage(
        key: args.key,
        title: args.title,
        onFinish: args.onFinish,
        subtitle: args.subtitle,
        actionWidget: args.actionWidget,
      );
    },
  );
}

class SuccessRouteArgs {
  const SuccessRouteArgs({
    this.key,
    required this.title,
    required this.onFinish,
    this.subtitle,
    this.actionWidget,
  });

  final Key? key;

  final String title;

  final VoidCallback onFinish;

  final String? subtitle;

  final Widget? actionWidget;

  @override
  String toString() {
    return 'SuccessRouteArgs{key: $key, title: $title, onFinish: $onFinish, subtitle: $subtitle, actionWidget: $actionWidget}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SuccessRouteArgs) return false;
    return key == other.key &&
        title == other.title &&
        onFinish == other.onFinish &&
        subtitle == other.subtitle &&
        actionWidget == other.actionWidget;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      title.hashCode ^
      onFinish.hashCode ^
      subtitle.hashCode ^
      actionWidget.hashCode;
}

/// generated route for
/// [ZoomDetailImagePage]
class ZoomDetailImageRoute extends PageRouteInfo<ZoomDetailImageRouteArgs> {
  ZoomDetailImageRoute({
    Key? key,
    required List<String> imageLinks,
    int? index,
    List<PageRouteInfo>? children,
  }) : super(
         ZoomDetailImageRoute.name,
         args: ZoomDetailImageRouteArgs(
           key: key,
           imageLinks: imageLinks,
           index: index,
         ),
         initialChildren: children,
       );

  static const String name = 'ZoomDetailImageRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ZoomDetailImageRouteArgs>();
      return ZoomDetailImagePage(
        key: args.key,
        imageLinks: args.imageLinks,
        index: args.index,
      );
    },
  );
}

class ZoomDetailImageRouteArgs {
  const ZoomDetailImageRouteArgs({
    this.key,
    required this.imageLinks,
    this.index,
  });

  final Key? key;

  final List<String> imageLinks;

  final int? index;

  @override
  String toString() {
    return 'ZoomDetailImageRouteArgs{key: $key, imageLinks: $imageLinks, index: $index}';
  }
}
