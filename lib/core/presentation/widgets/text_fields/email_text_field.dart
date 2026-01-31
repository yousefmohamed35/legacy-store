import 'package:legacy_store/core/data/validation/email_validator.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import 'generic_text_field.dart';

class EmailTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool isRequired;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final TextInputAction? textInputAction;

  const EmailTextField({
    super.key,
    required this.controller,
    this.isRequired = false,
    this.focusNode,
    this.nextFocusNode,
    this.textInputAction,
  });

  String? _validate(BuildContext context, String? value) {
    if (isRequired && (value == null || value.trim().isEmpty)) {
      return S.of(context).thisFieldIsRequired;
    }
    if (value != null && value.isNotEmpty && !value.isValidEmail()) {
      return context.locale.emailValidation;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GenericTextField(
          isRequired: isRequired,
          labelText: S.of(context).email,
          controller: controller,
          focusNode: focusNode,
          textInputAction: textInputAction,
          hint: S.of(context).enterEmail,
          type: TextInputType.emailAddress,
          validation: (v) => _validate(context, v),
          nextFocusNode: nextFocusNode,
          prefix: const Icon(Icons.email_outlined),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
      ],
    );
  }
}
