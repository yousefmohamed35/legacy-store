import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/core/presentation/widgets/error_screen.dart';
import 'package:legacy_store/feature/cart/presentation/manager/add_to_cart/add_to_cart_cubit.dart';
import 'package:legacy_store/feature/products/presentation/manager/products_cubit/products_cubit.dart';
import 'package:legacy_store/feature/products/presentation/view/widgets/product_detailes/product_detailes_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/constants/assets.dart';
import '../../../../di/injection_container.dart';
import '../manager/product_detailes_cubit/product_detailes_cubit.dart';

@RoutePage()
class ProductDetailsViewPage extends StatelessWidget {
  const ProductDetailsViewPage({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              locater<ProductDetailesCubit>()..getProductDetails(id: id),
        ),
        BlocProvider(create: (context) => locater<AddToCartCubit>()),
        BlocProvider(
          create: (context) =>
              locater<ProductsCubit>()
                ..getProducts(productsSource: ProductsSource.related, id: id),
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<ProductDetailesCubit, ProductDetailesState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () => Container(),
                loading: () => Center(
                  child: Lottie.asset(Assets.assetsLottieFootballAnimation),
                ),
                failed: (message) =>
                    Center(child: ErrorScreen(message: message)),
                success: (data) => ProductDetailesBody(product: data.data![0]),
              );
            },
          ),
        ),
      ),
    );
  }
}
