import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/buttons/app_button.dart';
import 'package:legacy_store/core/presentation/widgets/image_view_page_view.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:legacy_store/feature/cart/presentation/manager/add_to_cart/add_to_cart_cubit.dart';
import 'package:legacy_store/feature/cart/presentation/manager/cart_count/cart_count_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/data/enums/enums.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';
import '../../../../../cart/data/models/add_to_cart_model.dart';
import '../../../../data/models/product_detailes_model/product_detailes_datum.dart';
import 'product_detaile_widget.dart';
import 'product_detailes_icon_header.dart';
import 'related_products.dart';
import 'spanner_offer_widget.dart';

class ProductDetailesBody extends StatefulWidget {
  const ProductDetailesBody({super.key, required this.product});
  final ProductDetailesDatum product;

  @override
  State<ProductDetailesBody> createState() => _ProductDetailesBodyState();
}

class _ProductDetailesBodyState extends State<ProductDetailesBody> {
  String? selectedVariant;
  int selectedQuantity = 0;
  bool get isValidSelection {
    return selectedVariant != null && selectedQuantity > 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductDetailsIconHeader(),
                10.toHeight.verticalSpace,
                SpannerOfferWidget(
                  text:
                      'ORDER 2 ITEMS TO GET A DELIVERY DISCOUNT - ORDER 3 OR MORE FOR FREE SHIPPING',
                ),
                InkWell(
                  onTap: () {
                    context.pushRoute(
                      ZoomDetailImageRoute(imageLinks: widget.product.photos!),
                    );
                  },
                  child: ImagesViewerPageView(
                    images: (widget.product.photos!),
                    height: 390.toHeight,
                  ),
                ),
                10.toHeight.verticalSpace,
                ProductDetailWidget(
                  product: widget.product,
                  onChanged:
                      ({required String variantName, required int quantity}) {
                        setState(() {
                          selectedVariant = variantName;
                          selectedQuantity = quantity;
                        });
                      },
                ),
                20.toHeight.verticalSpace,
                Divider(height: 40.toHeight),
                RelatedProducts(productId: widget.product.id!),
                30.toHeight.verticalSpace,
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: BlocConsumer<AddToCartCubit, AddToCartState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      orElse: () => null,
                      success: (message) {
                        context.showSnackBar(
                          message: context.locale.productAddedToCart,
                          state: SnackBarStates.success,
                        );
                        context.read<CartCountCubit>().increment(
                          count: selectedQuantity,
                        );
                        context.replaceRoute(CartViewRoute());
                      },
                      failed: (message) => context.showSnackBar(
                        message: message,
                        state: SnackBarStates.error,
                      ),
                    );
                  },
                  builder: (context, state) {
                    return AppButton(
                      label: context.locale.addToCart,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      onPressed: () {
                        if (!isValidSelection) {
                          context.showSnackBar(
                            message: context.locale.allRequiredAttribute,
                            state: SnackBarStates.error,
                          );
                        } else {
                          context.read<AddToCartCubit>().addToCart(
                            AddToCartModel(
                              id: widget.product.id!.toString(),
                              variant: selectedVariant!,
                              quantity: selectedQuantity,
                            ),
                          );
                        }
                      },
                      isPrimary: false,

                      borderColor: AppColors.primaryColor,
                      child: Icon(Icons.shopping_cart_checkout, size: 20),
                    );
                  },
                ),
              ),

              // Expanded(
              //   child: AppButton(
              //     label: context.locale.checkout,
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 16,
              //       vertical: 12,
              //     ),
              //     onPressed: () {},

              //     child: Icon(
              //       Icons.payment,
              //       size: 20,
              //       color: AppColors.background,
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
        10.toHeight.verticalSpace,
      ],
    );
  }
}
