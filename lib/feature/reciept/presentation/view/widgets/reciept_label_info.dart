import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/reciept/data/models/reciept_label_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecieptLabelInfo extends StatelessWidget {
  const RecieptLabelInfo({super.key, required this.label});
  final RecieptLabelModel label;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label.title, style: context.textTheme.labelSmall),
        10.toWidth.horizontalSpace,
        Expanded(
          child: Text(
            label.value,
            textAlign: TextAlign.end,
            style: context.textTheme.bodyMedium?.copyWith(
              fontSize: 13.toFont,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
