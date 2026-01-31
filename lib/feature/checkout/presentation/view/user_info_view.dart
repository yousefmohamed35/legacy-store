import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/text_fields/generic_text_field.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/presentation/widgets/text_fields/email_text_field.dart';
import '../../../../core/presentation/widgets/text_fields/phone_text_field.dart';
import '../../data/models/user_info_model.dart';
import '../manager/checkout_cubit/checkout_cubit.dart';

class UserInfoView extends StatefulWidget {
  const UserInfoView({
    super.key,
    required this.formKey,
    required this.onValidate,
    required this.onValidationSuccess,
  });

  final GlobalKey<FormState> formKey;
  final Function(VoidCallback) onValidate;
  final VoidCallback onValidationSuccess;

  @override
  State<UserInfoView> createState() => _UserInfoViewState();
}

class _UserInfoViewState extends State<UserInfoView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneControllerOne = TextEditingController();
  final TextEditingController _phoneControllerTwo = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.onValidate(_validate);
  }

  // تحميل البيانات المحفوظة مسبقاً (لو موجودة)

  void _validate() {
    if (widget.formKey.currentState?.validate() ?? false) {
      // حفظ البيانات في الـ Cubit
      final userInfo = UserInfoModel(
        name: _nameController.text.trim(),
        phone: _phoneControllerOne.text.trim(),

        email: _emailController.text.trim(),
      );

      context.read<CheckoutCubit>().saveUserInfo(userInfo);
      widget.onValidationSuccess();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneControllerOne.dispose();
    _phoneControllerTwo.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: widget.formKey,
        child: Column(
          children: [
            GenericTextField(
              controller: _nameController,
              isRequired: true,
              labelText: context.locale.fullName,
              hint: context.locale.enterFullName,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
            ),
            20.toHeight.verticalSpace,
            EmailTextField(isRequired: true, controller: _emailController),
            20.toHeight.verticalSpace,
            PhoneTextField(
              isRequired: true,
              controller: _phoneControllerOne,
              hintText: context.locale.enterPhoneNumber1,
              labelText: context.locale.phoneNumber1,
            ),
            20.toHeight.verticalSpace,
            PhoneTextField(
              isRequired: false,
              controller: _phoneControllerTwo,
              hintText: context.locale.enterPhoneNumber2,
              labelText: context.locale.phoneNumber2,
            ),
          ],
        ),
      ),
    );
  }
}
