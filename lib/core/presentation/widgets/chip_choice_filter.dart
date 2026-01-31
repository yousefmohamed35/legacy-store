import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'drop_downs/drop_down_item.dart';

typedef OnChangeChip<T> = void Function(T value);

class ChipChoiceFilter<T> extends StatefulWidget {
  const ChipChoiceFilter({
    super.key,
    required this.items,
    required this.onSelect,
    required this.onRemove,
    required this.title,
    this.initialItems = const [],
  });

  final String title;
  final List<GenericDropdownMenuItem<T>> items;
  final OnChangeChip onSelect;
  final OnChangeChip onRemove;
  final List<T> initialItems;

  @override
  State<ChipChoiceFilter> createState() => _ChipChoiceFilterState();
}

class _ChipChoiceFilterState<T> extends State<ChipChoiceFilter<T>> {
  T? _selectedItem;

  @override
  void initState() {
    super.initState();
    if (widget.initialItems.isNotEmpty) {
      _selectedItem = widget.initialItems.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${widget.title}: ',
          style: context.textTheme.labelSmall?.copyWith(
            color: AppColors.secondText,
          ),
        ),
        10.verticalSpace,
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: widget.items.map((e) {
            final bool isSelected = _selectedItem == e.value;
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedItem = null;
                    widget.onRemove(e.value);
                  } else {
                    _selectedItem = e.value;
                    widget.onSelect(e.value);
                  }
                });
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isSelected
                            ? AppColors.secondaryDark
                            : AppColors.textFieldFilledColor,
                        width: isSelected ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      e.title,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    color: AppColors.textFieldFilledColor,
                    child: Text(
                      e.description!,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: AppColors.secondText,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
