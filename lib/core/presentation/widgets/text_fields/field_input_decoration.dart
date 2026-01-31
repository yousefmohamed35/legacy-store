import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';

import '../../../utilities/theme/app_colors.dart';

InputDecoration inputDecoration(
  BuildContext context, {
  required String hint,
  Widget? prefix,
}) {
  return InputDecoration(
    prefixIcon: prefix,
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
    counterText: '',
    hintStyle: context.textTheme.labelSmall?.copyWith(
      color: AppColors.textGray,
      fontSize: 12.toFont,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade300, width: 2),
      borderRadius: BorderRadius.circular(10),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade300, width: 2),
      borderRadius: BorderRadius.circular(10),
    ),
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.black, width: 2),
      borderRadius: BorderRadius.circular(10),
    ),
  );
}
