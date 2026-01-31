import 'package:flutter/material.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import '../../../../../../core/utilities/theme/app_colors.dart';

class ItemSizeWidget extends StatelessWidget {
  const ItemSizeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        return Card(
          color: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),

          child: SizedBox(
            height: 50.toHeight,
            width: 50.toWidth,
            child: Center(
              child: Text(
                'XXL',
                style: context.textTheme.bodyMedium?.copyWith(
                  fontSize: 18.toFont,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
