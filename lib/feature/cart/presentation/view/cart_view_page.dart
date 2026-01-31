import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/empty_screen.dart';
import 'package:legacy_store/feature/cart/presentation/manager/add_to_cart/add_to_cart_cubit.dart';
import 'package:legacy_store/feature/cart/presentation/manager/cart_count/cart_count_cubit.dart';
import 'package:legacy_store/feature/cart/presentation/manager/cart_product_cubit/cart_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/assets.dart';
import '../../../../core/presentation/widgets/cart_count_widget.dart';
import '../../../../core/presentation/widgets/error_screen.dart';
import '../../../../core/utilities/theme/app_colors.dart';
import '../../../../di/injection_container.dart';
import '../../data/models/cart_totals.dart';
import '../manager/remove_from_cart/remove_from_cart_cubit.dart';
import 'widgets/cart_view_body.dart';

@RoutePage()
class CartViewPage extends StatelessWidget {
  const CartViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<CartProductCubit>()..getCartProducts(),
      child: BlocProvider(
        create: (context) => locater<RemoveFromCartCubit>(),
        child: BlocProvider(
          create: (context) => locater<AddToCartCubit>(),
          child: SafeArea(
            top: false,
            child: Scaffold(
              appBar: AppBar(
                title: Text(context.locale.cart),
                backgroundColor: AppColors.secondaryLight,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
                actions: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: CartCountWidget(color: Colors.white),
                    ),
                  ),
                ],
              ),
              body: BlocBuilder<CartProductCubit, CartProductState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () => Container(),
                    loading: () => Center(
                      child: Lottie.asset(Assets.assetsLottieFootballAnimation),
                    ),
                    failed: (message) =>
                        Center(child: ErrorScreen(message: message)),
                    success: (data) {
                      final totals = calculateCartTotals(data);
                      final cartCount = data.fold<int>(
                        0,
                        (sum, item) => sum + item.quantity!,
                      );
                      context.read<CartCountCubit>().load(newCount: cartCount);
                      log(cartCount.toString());
                      return data.isEmpty
                          ? EmptyScreen()
                          : CartViewBody(products: data, totals: totals);
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
