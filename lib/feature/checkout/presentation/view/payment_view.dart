import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/cart/data/models/cart_totals.dart';
import 'package:legacy_store/feature/cart/presentation/view/widgets/copoun_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/assets.dart';
import '../../../../core/data/enums/enums.dart';
import '../../../../core/utilities/theme/app_colors.dart';
import '../../data/models/payment_info.dart';
import '../manager/checkout_cubit/checkout_cubit.dart';
import '../manager/copoun_cubit/copound_cubit.dart';
import 'widgets/payment_methods/payment_method_tile.dart';
import 'widgets/payment_methods/show_amount_widget.dart';

class PaymentView extends StatefulWidget {
  const PaymentView({
    super.key,
    required this.formKey,
    required this.onValidate,
    required this.onValidationSuccess,
    required this.totalAmount,
    required this.discount,
  });

  final GlobalKey<FormState> formKey;
  final Function(VoidCallback) onValidate;
  final VoidCallback onValidationSuccess;
  final double totalAmount;
  final double discount;

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  PaymentMethod _selectedMethod = PaymentMethod.cash;

  double _shippingCost = 0;
  double _totalAmountPlusShipping = 0;
  double discount = 0;
  String? text;
  double totalAmount = 0;
  String email = '';
  @override
  void initState() {
    super.initState();
    widget.onValidate(_validate);
    _loadData();
  }

  void _loadData() {
    final cubit = context.read<CheckoutCubit>();

    _shippingCost = cubit.addressInfo!.cost.toDouble();
    discount = widget.discount;
    totalAmount = widget.totalAmount;
    email = cubit.userInfo!.email;
    _totalAmountPlusShipping =
        widget.totalAmount + _shippingCost - widget.discount;

    final savedData = cubit.paymentInfo;
    if (savedData != null) {
      _selectedMethod = _getPaymentMethodFromString(savedData.paymentOption);
    }

    setState(() {});
  }

  PaymentMethod _getPaymentMethodFromString(String method) {
    switch (method) {
      case 'cash_on_delivery':
        return PaymentMethod.cash;
      case 'credit-card':
        return PaymentMethod.bank;
      default:
        return PaymentMethod.cash;
    }
  }

  String _getPaymentMethodString(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return 'cash_on_delivery';
      case PaymentMethod.bank:
        return 'credit-card';
    }
  }

  void _validate() {
    final paymentInfo = PaymentInfo(
      paymentOption: _getPaymentMethodString(_selectedMethod),
    );

    context.read<CheckoutCubit>().savePaymentInfo(paymentInfo);
    widget.onValidationSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.locale.pleaseSelectYourPaymentMethod,
              style: context.textTheme.labelSmall?.copyWith(
                color: AppColors.textGray,
                fontSize: 15.toFont,
              ),
            ),
            16.toHeight.verticalSpace,

            // Cash Payment Option
            PaymentMethodTile(
              value: PaymentMethod.cash,
              groupValue: _selectedMethod,
              onTap: () {
                setState(() {
                  _selectedMethod = PaymentMethod.cash;
                });
              },
              title: context.locale.cash,
              iconPath: Assets.assetsSvgCash,
            ),

            // PaymentMethodTile(
            //   value: PaymentMethod.bank,
            //   groupValue: _selectedMethod,
            //   onTap: () {
            //     setState(() {
            //       _selectedMethod = PaymentMethod.bank;
            //     });
            //   },
            //   title: context.locale.creditCard,
            //   iconPath: Assets.assetsSvgIconBanks,
            // ),
            16.toHeight.verticalSpace,
            BlocListener<CopoundCubit, CopoundState>(
              listener: (context, state) {
                state.maybeWhen(
                  orElse: () {
                    text = null;
                    setState(() {});
                  },
                  failure: (message) {
                    text = message;
                    setState(() {});
                  },
                  success: (copounResponseModel) {
                    final totals = calculateCartTotalsCopoun(
                      copounResponseModel.cart!,
                    );
                    setState(() {
                      discount = totals.totalDiscount;
                      totalAmount = totals.totalPrice;
                      _totalAmountPlusShipping =
                          totalAmount + _shippingCost - discount;
                      if (copounResponseModel.responseMessage!.message! ==
                          'Invalid coupon!') {
                        text = context.locale.yourCouponCodeIsInvalid;
                      } else {
                        text = context.locale.yourCouponCodeAppliedSuccessfully;
                      }
                    });
                  },
                );
              },
              child: CopounWidget(email: email),
            ),
            Visibility(
              visible: text != null,
              child: Row(
                children: [
                  Icon(
                    Icons.info,
                    color:
                        text == context.locale.yourCouponCodeAppliedSuccessfully
                        ? AppColors.successColor
                        : AppColors.error,
                    size: 20.sp,
                  ),
                  8.toWidth.horizontalSpace,
                  Expanded(
                    child: Text(
                      text ?? '',
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 14.toFont,
                        color:
                            text ==
                                context.locale.yourCouponCodeAppliedSuccessfully
                            ? AppColors.successColor
                            : AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            16.toHeight.verticalSpace,
            ShowAmountWidget(
              // subtotal: _subtotal,
              costShipping: _shippingCost,
              discount: discount,
              totalAmount: totalAmount,
              totalAmountPlusShipping: _totalAmountPlusShipping,
              // total: _totalAmount,
            ),
          ],
        ),
      ),
    );
  }
}
