import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:legacy_store/feature/cart/data/models/cart_product_model/cart_product_datum.dart';
import 'package:legacy_store/feature/cart/data/models/cart_totals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/presentation/widgets/buttons/app_button.dart';
import 'cart_products.dart';
import 'transaction_widget.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key, required this.products, required this.totals});
  final List<CartProductDatum> products;
  final CartTotals totals;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CartProducts(cartProducts: products),
                  20.toHeight.verticalSpace,
                  TransactionWidget(totals: totals),
                ],
              ),
            ),
          ),
          20.toHeight.verticalSpace,
          AppButton(
            label: context.locale.checkout,
            onPressed: () {
              context.pushRoute(
                CheckoutViewRoute(
                  totalAmount: totals.totalPrice,
                  discount: totals.totalDiscount,
                ),
              );
            },
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
