import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/increase_and_decrease_widget.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        : Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                Text(
                  '${context.locale.quantity}: ${widget.totalQuantity}',
                  style: context.textTheme.labelSmall,
                ),
                10.toHeight.verticalSpace,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IncreaseAndDecreaseWidget(onTap: increase, icon: Icons.add),
                    8.toWidth.horizontalSpace,
                    Text(quantity.toString()),
                    8.toWidth.horizontalSpace,
                    IncreaseAndDecreaseWidget(
                      onTap: decrease,
                      icon: Icons.remove,
                    ),
                  ],
                ),
              ],
            ),
          );
  }
}
