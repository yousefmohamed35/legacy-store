import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/constants/assets.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/buttons/app_button.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legacy_store/feature/cart/presentation/manager/cart_count/cart_count_cubit.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/data/enums/enums.dart';
import '../../manager/checkout_cubit/checkout_cubit.dart';
import '../address_info_view.dart';
import '../payment_view.dart';
import '../user_info_view.dart';
import 'stepper/info_request_stepper.dart';

class CheckoutViewBody extends StatefulWidget {
  const CheckoutViewBody({
    super.key,
    required this.totalAmount,
    required this.discount,
  });

  final double totalAmount;
  final double discount;

  @override
  State<CheckoutViewBody> createState() => _CheckoutViewBodyState();
}

class _CheckoutViewBodyState extends State<CheckoutViewBody> {
  InfoRequestStep _currentStep = InfoRequestStep.userInfo;

  final GlobalKey<FormState> _userInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _addressInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _paymentFormKey = GlobalKey<FormState>();

  VoidCallback? _validateCurrentStep;

  void _onNext() {
    // Validate current step before moving to next
    if (_validateCurrentStep != null) {
      _validateCurrentStep!();
    } else {
      _moveToNextStep();
    }
  }

  void _moveToNextStep() async {
    if (_currentStep.index < InfoRequestStep.values.length - 1) {
      setState(() {
        _currentStep = InfoRequestStep.values[_currentStep.index + 1];
      });
    } else {
      await context.read<CheckoutCubit>().completeCheckout();
    }
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case InfoRequestStep.userInfo:
        return UserInfoView(
          formKey: _userInfoFormKey,
          onValidate: (callback) => _validateCurrentStep = callback,
          onValidationSuccess: _moveToNextStep,
        );
      case InfoRequestStep.addressInfo:
        return AddressInfoView(
          formKey: _addressInfoFormKey,
          onValidate: (callback) => _validateCurrentStep = callback,
          onValidationSuccess: _moveToNextStep,
        );
      case InfoRequestStep.paymentInfo:
        return PaymentView(
          totalAmount: widget.totalAmount,
          discount: widget.discount,
          formKey: _paymentFormKey,
          onValidate: (callback) => _validateCurrentStep = callback,
          onValidationSuccess: _moveToNextStep,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutCubit, CheckoutState>(
      listener: (context, state) {
        state.when(
          initial: (_, __, ___) {},
          loading: (_, __, ___) {
            Center(child: Lottie.asset(Assets.assetsLottieFootballAnimation));
          },
          successCart: (htmlData) {
            log('HTML Data: $htmlData');
            // context.pushRoute(
            //   PaymentViewPageRoute(
            //     htmlData: htmlData,
            //   ),
            // );
          },
          success: (orderResponse) {
            context.pushRoute(
              SuccessRoute(
                title: 'تم انشاء الطلب بنجاح',
                onFinish: () {
                  AutoRouterX(context).router.replaceAll([
                    RecieptViewRoute(checkoutResponse: orderResponse),
                  ]);
                  context.read<CheckoutCubit>().resetCheckout();
                  context.read<CartCountCubit>().reset();
                },
              ),
            );
          },
          error: (message) {
            // عرض رسالة خطأ
            context.showSnackBar(message: message, state: SnackBarStates.error);
          },
          dataUpdated: (_, __, ___) {},
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Column(
          children: [
            InfoRequestStepper(currentStep: _currentStep),
            20.toHeight.verticalSpace,
            Expanded(child: _buildCurrentStep()),
            16.toHeight.verticalSpace,
            BlocBuilder<CheckoutCubit, CheckoutState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  loading: (_, __, ___) => true,
                  orElse: () => false,
                );

                return AppButton(
                  width: double.infinity,
                  label: _currentStep == InfoRequestStep.paymentInfo
                      ? context.locale.confirm
                      : context.locale.next,
                  onPressed: isLoading ? null : _onNext,
                  isLoading: isLoading,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
