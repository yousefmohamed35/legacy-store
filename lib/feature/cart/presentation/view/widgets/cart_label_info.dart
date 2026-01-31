import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';

class CartLabelInfo extends StatelessWidget {
  const CartLabelInfo({super.key, required this.title, required this.price});
  final String title;
  final String price;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: context.textTheme.labelMedium?.copyWith(
            fontSize: 16.toFont,
            fontWeight: FontWeight.w400,
          ),
        ),

        Text(price, style: context.textTheme.bodyMedium),
      ],
    );
  }
}
