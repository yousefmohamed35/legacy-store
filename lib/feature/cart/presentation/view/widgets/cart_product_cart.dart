import 'package:legacy_store/core/presentation/widgets/app_cached_network_image.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/presentation/widgets/increase_and_decrease_row_updated.dart';
import '../../../../../di/injection_container.dart';
import '../../../data/models/cart_product_model/cart_product_datum.dart';
import '../../manager/delete_from_cart/delete_product_from_cart_cubit.dart';
import 'cart_card_description.dart';
import 'delete_item.dart';

class CartProductCard extends StatelessWidget {
  const CartProductCard({super.key, required this.cartProduct});
  final CartProductDatum cartProduct;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<DeleteProductFromCartCubit>(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AppCachedNetworkImage(
                imageUrl: cartProduct.product!.thumbnailImg!,
                height: 95,
                width: 90,
                fit: BoxFit.fill,
              ),
            ),
            10.toWidth.horizontalSpace,
            Expanded(child: CartCardDescription(cartProduct: cartProduct)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                DeleteItem(
                  cartId: cartProduct.id!,
                  productId: cartProduct.productId.toString(),
                ),
                40.toHeight.verticalSpace,
                IncreaseAndDecreaseRowUpdated(
                  intialQuantity: cartProduct.quantity!,
                  cartProduct: cartProduct,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
