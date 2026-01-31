import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/utilities/theme/app_colors.dart';
import '../../../../../cart/presentation/view/widgets/cart_label_info.dart';

class ShowAmountWidget extends StatelessWidget {
  const ShowAmountWidget({
    super.key,
    required this.costShipping,
    required this.discount,
    required this.totalAmount,
    required this.totalAmountPlusShipping,
  });
  final double costShipping;
  final double discount;
  final double totalAmount;
  final double totalAmountPlusShipping;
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
            price: '$totalAmount جنيه',
          ),
          CartLabelInfo(
            title: context.locale.shipping,
            price: '$costShipping جنيه',
          ),
          CartLabelInfo(
            title: context.locale.discount,
            price: '$discount جنيه',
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
            price: '$totalAmountPlusShipping جنيه',
          ),
        ],
      ),
    );
  }
}
