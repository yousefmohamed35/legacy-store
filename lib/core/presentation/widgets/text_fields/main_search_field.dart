import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../utilities/theme/app_colors.dart';
import 'generic_text_field.dart';

class MainSearchField extends StatelessWidget {
  const MainSearchField({
    super.key,
    this.controller,
    this.hasFilter = true,
    this.isEnabled = true,
    this.onFilterTap,
    this.onTap,
    this.onChange,
    this.hint,
  });

  final TextEditingController? controller;
  final VoidCallback? onFilterTap;
  final bool hasFilter;
  final bool isEnabled;
  final VoidCallback? onTap;
  final void Function(String text)? onChange;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onTap,
            child: GenericTextField(
              hasValidation: false,
              controller: controller,
              hint: hint ?? context.locale.search,
              backgroundColor: Colors.white,
              enabled: isEnabled,
              onChange: onChange,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              hasBorder: true,
              prefix: const Icon(Icons.search, color: AppColors.primaryDark),
            ),
          ),
        ),
        if (hasFilter) ...[
          8.toWidth.horizontalSpace,
          IconButton(
            onPressed: onFilterTap,
            icon: const Icon(
              PhosphorIcons.sliders,
              size: 30,
              color: Colors.white,
            ),
          ),
        ],
      ],
    );
  }
}
