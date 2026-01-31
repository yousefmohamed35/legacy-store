import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/increase_and_decrease_widget.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';

class IncreaseAndDecreaseRow extends StatefulWidget {
  const IncreaseAndDecreaseRow({
    super.key,
    required this.totalQuantity,
    required this.onQuantityChanged,
  });
  final int totalQuantity;
  final ValueChanged<int> onQuantityChanged;
  @override
  State<IncreaseAndDecreaseRow> createState() => _IncreaseAndDecreaseRowState();
}

class _IncreaseAndDecreaseRowState extends State<IncreaseAndDecreaseRow> {
  int quantity = 1;
  void increase() {
    if (quantity < widget.totalQuantity) {
      setState(() => quantity++);
      widget.onQuantityChanged(quantity);
    }
  }

  void decrease() {
    if (quantity > 1) {
      setState(() => quantity--);
      widget.onQuantityChanged(quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.totalQuantity == 0
        ? Text('out of stock')
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Quantity: ',
                style: context.textTheme.labelSmall?.copyWith(
                  color: AppColors.textGray,
                ),
              ),
              16.toWidth.horizontalSpace,
              IncreaseAndDecreaseWidget(onTap: increase, icon: Icons.add),
              12.toWidth.horizontalSpace,
              Text(quantity.toString()),
              12.toWidth.horizontalSpace,
              IncreaseAndDecreaseWidget(onTap: decrease, icon: Icons.remove),
            ],
          );
  }
}
