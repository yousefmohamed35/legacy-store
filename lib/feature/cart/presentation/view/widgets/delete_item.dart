import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/feature/cart/presentation/manager/delete_from_cart/delete_product_from_cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/utilities/theme/app_colors.dart';
import '../../manager/cart_product_cubit/cart_product_cubit.dart';

class DeleteItem extends StatelessWidget {
  const DeleteItem({super.key, required this.cartId, required this.productId});
  final int cartId;
  final String productId;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteProductFromCartCubit, DeleteProductFromCartState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () {},
          failed: (message) {
            context.showSnackBar(message: message, state: SnackBarStates.error);
          },
          success: () {
            context.showSnackBar(
              message: context.locale.productRemovedFromCart,
              state: SnackBarStates.success,
            );
            context.read<CartProductCubit>().getCartProducts();
          },
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () => InkWell(
            onTap: () => context
                .read<DeleteProductFromCartCubit>()
                .deleteProduct(cartId: cartId, productId: productId),
            child: Icon(Icons.close, color: AppColors.secondaryColor),
          ),
          loading: () => SizedBox(
            height: 30,
            width: 30,
            child: CircularProgressIndicator.adaptive(),
          ),
        );
      },
    );
  }
}
