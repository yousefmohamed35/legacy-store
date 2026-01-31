import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/feature/cart/data/models/add_to_cart_model.dart';
import 'package:legacy_store/feature/cart/presentation/manager/add_to_cart/add_to_cart_cubit.dart';
import 'package:legacy_store/feature/cart/presentation/manager/cart_product_cubit/cart_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../feature/cart/data/models/cart_product_model/cart_product_datum.dart';
import '../../../feature/cart/presentation/manager/remove_from_cart/remove_from_cart_cubit.dart';
import 'increase_and_decrease_widget.dart';

class IncreaseAndDecreaseRowUpdated extends StatefulWidget {
  const IncreaseAndDecreaseRowUpdated({
    super.key,
    required this.intialQuantity,
    required this.cartProduct,
  });
  final int intialQuantity;
  final CartProductDatum cartProduct;
  @override
  State<IncreaseAndDecreaseRowUpdated> createState() =>
      _IncreaseAndDecreaseRowUpdatedState();
}

class _IncreaseAndDecreaseRowUpdatedState
    extends State<IncreaseAndDecreaseRowUpdated> {
  late int quantity;
  @override
  void initState() {
    quantity = widget.intialQuantity;

    super.initState();
  }

  void increase() {
    setState(() => quantity++);
    if (quantity > widget.intialQuantity) {
      context.read<AddToCartCubit>().addToCart(
        AddToCartModel(
          id: widget.cartProduct.productId.toString(),
          quantity: quantity - widget.intialQuantity,
          variant: widget.cartProduct.variation,
        ),
      );
    }
  }

  void decrease() {
    if (quantity > 0) {
      setState(() => quantity--);
      //  log('quantity: $quantity, intialQuantity: ${widget.intialQuantity}');
      context.read<RemoveFromCartCubit>().removeFromCart(
        cartId: widget.cartProduct.id!,
        productId: widget.cartProduct.productId.toString(),
        body: AddToCartModel(
          id: widget.cartProduct.productId.toString(),
          quantity: quantity,
          variant: widget.cartProduct.variation,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        //mainAxisSize: MainAxisSize.min,
        children: [
          BlocConsumer<AddToCartCubit, AddToCartState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () {},
                success: (message) {
                  if (message == 'Stock out') {
                    context.showSnackBar(
                      message: message,
                      state: SnackBarStates.error,
                    );
                    context.read<CartProductCubit>().getCartProducts();
                    return;
                  }
                  context.showSnackBar(
                    message: context.locale.productUpdatedInCart,
                  );
                  context.read<CartProductCubit>().getCartProducts();
                },
              );
            },
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () =>
                    IncreaseAndDecreaseWidget(onTap: increase, icon: Icons.add),
                loading: () {
                  return SizedBox(
                    width: 30,
                    height: 20,
                    child: CircularProgressIndicator.adaptive(),
                  );
                },
              );
            },
          ),

          Text(quantity.toString()),

          BlocConsumer<RemoveFromCartCubit, RemoveFromCartState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () {},
                success: (message) {
                  if (message == 'Stock out') {
                    context.showSnackBar(
                      message: message!,
                      state: SnackBarStates.error,
                    );
                    context.read<CartProductCubit>().getCartProducts();
                    return;
                  }
                  context.showSnackBar(
                    message: context.locale.productUpdatedInCart,
                  );
                  context.read<CartProductCubit>().getCartProducts();
                },
              );
            },
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () => IncreaseAndDecreaseWidget(
                  onTap: decrease,
                  icon: Icons.remove,
                ),
                loading: () {
                  return SizedBox(
                    width: 30,
                    height: 20,
                    child: CircularProgressIndicator.adaptive(),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
