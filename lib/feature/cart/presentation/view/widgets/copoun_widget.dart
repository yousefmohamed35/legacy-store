import 'dart:developer';

import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/presentation/widgets/buttons/app_button.dart';
import '../../../../../core/presentation/widgets/text_fields/generic_text_field.dart';
import '../../../../../core/utilities/theme/app_colors.dart';
import '../../../../checkout/data/models/copoun_request.dart';
import '../../../../checkout/presentation/manager/copoun_cubit/copound_cubit.dart';

class CopounWidget extends StatefulWidget {
  const CopounWidget({super.key, required this.email});
  final String email;

  @override
  State<CopounWidget> createState() => _CopounWidgetState();
}

class _CopounWidgetState extends State<CopounWidget> {
  final TextEditingController _copounController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _copounController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GenericTextField(
              contentPadding: EdgeInsets.all(8),
              controller: _copounController,
              hasBorder: false,
              hint: context.locale.discountCode,
              backgroundColor: AppColors.cardBG,
              prefix: const Icon(
                Icons.discount_outlined,
                size: 20,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          8.toWidth.horizontalSpace,
          BlocConsumer<CopoundCubit, CopoundState>(
            listener: (context, state) {
              state.whenOrNull(
                loading: () {
                  log('Applying copoun loading');
                },
                success: (copounResponseModel) {
                  log(
                    'Applying copoun success: ${copounResponseModel.responseMessage}',
                  );
                },
                failure: (message) {
                  log('Applying copoun failure: $message');
                },
              );
            },
            builder: (context, state) {
              return AppButton(
                label: context.locale.apply,
                isLoading: state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<CopoundCubit>().applyCouponCode(
                      copoun: CopounRequest(
                        email: widget.email,
                        code: _copounController.text,
                      ),
                    );
                  }
                },
                padding: EdgeInsets.all(12),
              );
            },
          ),
        ],
      ),
    );
  }
}
