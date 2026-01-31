import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/cart/data/models/cart_totals.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utilities/theme/app_colors.dart';
import 'cart_label_info.dart';

class TransactionWidget extends StatelessWidget {
  const TransactionWidget({super.key, required this.totals});
  final CartTotals totals;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBG,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 15.toHeight,
        children: [
          CartLabelInfo(
            title: context.locale.amount,
            price: '${totals.totalPrice} جنيه',
          ),
          CartLabelInfo(
            title: context.locale.shipping,
            price: '${totals.totalShippingCost} جنيه',
          ),
          CartLabelInfo(
            title: context.locale.discount,
            price: '${totals.totalDiscount} جنيه',
          ),
          DottedLine(
            direction: Axis.horizontal,
            lineLength: double.infinity,
            lineThickness: 1,
            dashLength: 5,
            dashColor: AppColors.secondaryDark,
          ),
          CartLabelInfo(
            title: context.locale.totalAmount,
            price:
                '${totals.totalPrice + totals.totalShippingCost - totals.totalDiscount} جنيه',
          ),
        ],
      ),
    );
  }
}
