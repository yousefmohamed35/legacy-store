import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/drop_downs/drop_down_item.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/products/data/models/product_detailes_model/product_detailes_datum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import '../../../../../../core/presentation/widgets/app_cached_network_image.dart';
import '../../../../../../core/presentation/widgets/chip_choice_filter.dart';
import '../../../../../../core/presentation/widgets/increase_and_decrease_row.dart';
import '../../../../../../core/presentation/widgets/rating_widgets.dart';
import '../../../../../../core/utilities/theme/app_colors.dart';
import 'product_category_detailes.dart';

class ProductDetailWidget extends StatefulWidget {
  const ProductDetailWidget({
    super.key,
    required this.product,
    required this.onChanged,
  });
  final ProductDetailesDatum product;
  final void Function({required String variantName, required int quantity})
  onChanged;
  @override
  State<ProductDetailWidget> createState() => _ProductDetailWidgetState();
}

class _ProductDetailWidgetState extends State<ProductDetailWidget> {
  int quantity = 0;
  String? selectedVariantName;
  int selectedQuantity = 0;
  String? width;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductCategoryDetailesWidget(category: widget.product.category!),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.product.name!,
                style: context.textTheme.titleMedium?.copyWith(
                  fontSize: 20.toFont,
                ),
              ),
            ],
          ),
          10.toHeight.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppCachedNetworkImage(imageUrl: widget.product.brand!.logo!),
            ],
          ),
          Divider(height: 40.toHeight),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${context.locale.price}: ',
                style: context.textTheme.labelSmall?.copyWith(
                  color: AppColors.textGray,
                ),
              ),
              5.toHeight.verticalSpace,
              Text(
                '${widget.product.price! - (widget.product.discount ?? 0)}EGP',
                style: context.textTheme.bodyMedium?.copyWith(
                  fontSize: 20.toFont,
                  color: AppColors.secondaryDark,
                ),
              ),
            ],
          ),
          Divider(height: 40.toHeight),
          ChipChoiceFilter(
            items: widget.product.stocks!
                .map(
                  (e) => GenericDropdownMenuItem(
                    title: e.variant!,
                    value: e.id,
                    description: 'w: ${e.width}',
                  ),
                )
                .toList(),
            onSelect: (value) {
              final stock = widget.product.stocks!.firstWhere(
                (element) => element.id == value,
              );
              setState(() {});
              quantity = stock.qty!;
              selectedVariantName = stock.variant!;
              width = stock.width!;
              widget.onChanged(
                variantName: selectedVariantName!,
                quantity: quantity == 0 ? 0 : 1,
              );
            },
            onRemove: (value) {
              setState(() {});
              quantity = 0;
              selectedVariantName = null;
              width = null;
              widget.onChanged(
                variantName: selectedVariantName ?? '',
                quantity: 0,
              );
            },
            title: context.locale.allRequiredAttribute,
          ),
          10.toHeight.verticalSpace,
          if (selectedVariantName != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(
                      'width: $width',
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 16.toFont,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    10.toHeight.verticalSpace,
                    IncreaseAndDecreaseRow(
                      totalQuantity: quantity,
                      onQuantityChanged: (quantity) => widget.onChanged(
                        variantName: selectedVariantName!,
                        quantity: quantity,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            10.toHeight.verticalSpace,
          ],
          Text(
            '${context.locale.productDetails}:',
            style: context.textTheme.bodyMedium?.copyWith(fontSize: 16.toFont),
          ),
          10.toHeight.verticalSpace,
          HtmlWidget(
            widget.product.description!,
            textStyle: context.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
