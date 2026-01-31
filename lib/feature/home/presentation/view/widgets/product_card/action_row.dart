import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/app_cached_network_image.dart';
import 'package:legacy_store/core/presentation/widgets/image_view_page_view.dart';
import 'package:legacy_store/core/presentation/widgets/increase_and_decrease_row.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/home/data/models/product_model/product_datum.dart';
import '../../../../../../core/presentation/widgets/app_dialog/dialog_manager.dart';
import '../../../../../../core/presentation/widgets/buttons/app_button.dart';
import '../../../../../../core/presentation/widgets/increase_and_decrease_widget.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';

class ActionRow extends StatelessWidget {
  const ActionRow({super.key, required this.product});
  final ProductDatum product;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: -20.h,
      left: 16.w,
      right: 16.w,
      child: Row(
        children: [
          Card(
            color: AppColors.primaryDark,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: InkWell(
                onTap: () {
                  DialogManager.showAppDialog(
                    context: context,
                    child: ProductDialogInfo(product: product),
                  );
                },
                child: const Icon(Icons.remove_red_eye, color: Colors.white),
              ),
            ),
          ),

          5.horizontalSpace,
          Expanded(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              margin: EdgeInsets.zero,
              child: AppButton(
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
                onPressed: () {},
                label: 'Add to Cart',
                backgroundColor: Colors.white,
                textStyle: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondaryDark,
                  fontWeight: FontWeight.w300,
                ),
                child: const Icon(
                  Icons.add_shopping_cart,
                  color: AppColors.secondaryDark,
                ),
              ),
            ),
          ),
          5.horizontalSpace,
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: const Icon(Icons.favorite_border),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDialogInfo extends StatelessWidget {
  const ProductDialogInfo({super.key, required this.product});

  final ProductDatum product;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.close),
        10.toHeight.verticalSpace,
        ImagesViewerPageView(images: product.photos!, height: 300.toHeight),
        30.toHeight.verticalSpace,
        Text(product.name!),
        Divider(height: 40.toHeight),
        Row(
          children: [
            Text(
              '${context.locale.price}:',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textGray,
              ),
            ),
            10.toWidth.horizontalSpace,
            Text(
              '${product.basePrice}EGP',
              style: context.textTheme.bodyMedium?.copyWith(
                fontSize: 22.toFont,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
            5.toWidth.horizontalSpace,
            Text(
              '/',
              style: context.textTheme.labelSmall?.copyWith(
                color: AppColors.textGray,
              ),
            ),
          ],
        ),
        Divider(height: 40.toHeight),
        Row(
          children: [
            Text(
              'Available Sizes:',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textGray,
              ),
            ),
            10.toWidth.horizontalSpace,
            Chip(
              label: Text('M'),
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppColors.secondText),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            Chip(
              label: Text('L'),
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppColors.primaryColor, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            Chip(
              label: Text('XL'),
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppColors.secondText),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              'Quantity:',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textGray,
              ),
            ),
            20.toWidth.horizontalSpace,
            IncreaseAndDecreaseWidget(icon: Icons.remove, onTap: () {}),
            10.toWidth.horizontalSpace,
            Text('1'),
            10.toWidth.horizontalSpace,
            IncreaseAndDecreaseWidget(icon: Icons.add, onTap: () {}),
          ],
        ),
        Divider(height: 40.toHeight),
        Row(
          children: [
            Text(
              '${context.locale.totalAmount}:',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textGray,
              ),
            ),
            10.toWidth.horizontalSpace,
            Text(
              '${product.basePrice} EGP',
              style: context.textTheme.bodyMedium?.copyWith(
                fontSize: 20.toFont,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        20.toHeight.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppButton(
              onPressed: () {},
              label: context.locale.addToCart,
              backgroundColor: AppColors.secondaryDark,
              textStyle: context.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
