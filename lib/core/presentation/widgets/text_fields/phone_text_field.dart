import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/text_fields/generic_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../generated/l10n.dart';

class PhoneTextField extends StatefulWidget {
  final TextEditingController controller;
  final bool isRequired;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final String hintText;
  final String labelText;

  const PhoneTextField({
    super.key,
    required this.controller,
    this.isRequired = false,
    this.focusNode,
    this.textInputAction,
    required this.hintText,
    required this.labelText,
  });

  @override
  State<PhoneTextField> createState() => _PhoneTextFieldState();
}

class _PhoneTextFieldState extends State<PhoneTextField> {
  String? _validate(BuildContext context, String? value) {
    if (widget.isRequired && (value == null || value.trim().isEmpty)) {
      return S.of(context).thisFieldIsRequired;
    }

    if (value == null || value.isEmpty) return null;

    /// Egyptian numbers only
    final egyptRegex = RegExp(r'^1[0-2,5]{1}[0-9]{8}$');

    if (!egyptRegex.hasMatch(value)) {
      return context.locale.mobileNumberValidation;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return GenericTextField(
      isRequired: widget.isRequired,
      labelText: widget.labelText,
      hasValidation: widget.isRequired,
      controller: widget.controller,
      focusNode: widget.focusNode,
      textInputAction: widget.textInputAction,
      hint: widget.hintText,
      type: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        FilteringTextInputFormatter.deny('٠', replacementString: '0'),
        FilteringTextInputFormatter.deny('١', replacementString: '1'),
        FilteringTextInputFormatter.deny('٢', replacementString: '2'),
        FilteringTextInputFormatter.deny('٣', replacementString: '3'),
        FilteringTextInputFormatter.deny('٤', replacementString: '4'),
        FilteringTextInputFormatter.deny('٥', replacementString: '5'),
        FilteringTextInputFormatter.deny('٦', replacementString: '6'),
        FilteringTextInputFormatter.deny('٧', replacementString: '7'),
        FilteringTextInputFormatter.deny('٨', replacementString: '8'),
        FilteringTextInputFormatter.deny('٩', replacementString: '9'),
        ZeroBlockingTextInputFormatter(),
      ],
      prefix: Padding(
        padding: const EdgeInsetsDirectional.only(start: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Image.asset(
              'icons/flags/png100px/eg.png',
              package: 'country_icons',
              width: 24,
            ),
            10.horizontalSpace,
            Text("+20", style: context.textTheme.bodySmall),
            10.horizontalSpace,
          ],
        ),
      ),

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      validation: (v) => _validate(context, v),
    );
  }
}

class ZeroBlockingTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.startsWith('0')) {
      return const TextEditingValue(text: '1');
    }
    return newValue;
  }
}
