import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/buttons/app_button.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/feature/cart/presentation/manager/cart_count/cart_count_cubit.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/services/core_utils/date_formatter.dart';
import '../../../../../core/services/navigation/app_router.dart';
import '../../../../checkout/data/models/checkout_response_model/checkout_response_model.dart';
import '../../../data/models/reciept_label_model.dart';
import 'user_info_col.dart';

class RecieptViewBody extends StatelessWidget {
  const RecieptViewBody({super.key, required this.checkoutResponse});
  final CheckoutResponseModel checkoutResponse;
  @override
  Widget build(BuildContext context) {
    final shippingAddress =
        checkoutResponse.data!.orders!.first.shippingAddress;
    final item = checkoutResponse.data!.orders!.first.items!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 48),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.cardBG,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      context.locale.order,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 15.toFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    5.toHeight.verticalSpace,
                    Text(
                      ' ${context.locale.orderNumber}: #${checkoutResponse.data!.orders!.first.orderCode!}',
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 15.toFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    5.toHeight.verticalSpace,
                    Text(
                      ' ${context.locale.date}: ${formateTime(checkoutResponse.data!.createdAt!.toString(), 'yyyy/MM/dd HH:mm a')}',
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 15.toFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    20.toHeight.verticalSpace,
                    DottedLine(),
                    20.toHeight.verticalSpace,
                    Text(context.locale.customerInfo),
                    10.toHeight.verticalSpace,
                    UserInfoCol(
                      labels: [
                        RecieptLabelModel(
                          title: context.locale.name,
                          value: shippingAddress!.name!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.email,
                          value: shippingAddress.email!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.phone,
                          value: shippingAddress.phone!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.address,
                          value: shippingAddress.address!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.country,
                          value: shippingAddress.country!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.state,
                          value: shippingAddress.state!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.city,
                          value: shippingAddress.city!,
                        ),
                      ],
                    ),
                    10.toHeight.verticalSpace,
                    DottedLine(),
                    20.toHeight.verticalSpace,
                    Text(context.locale.orderDetails),
                    10.toHeight.verticalSpace,
                    UserInfoCol(
                      labels: [
                        RecieptLabelModel(
                          title: context.locale.name,
                          value:
                              '${item.first.productName!} x${item.first.quantity!}',
                        ),
                        RecieptLabelModel(
                          title: context.locale.price,
                          value:
                              '${item.first.price! / item.first.quantity!} ج.م',
                        ),
                      ],
                    ),
                    10.toHeight.verticalSpace,
                    DottedLine(),
                    20.toHeight.verticalSpace,
                    Text(context.locale.paymentDetails),
                    10.toHeight.verticalSpace,
                    UserInfoCol(
                      labels: [
                        RecieptLabelModel(
                          title: context.locale.paymentMethod,
                          value:
                              checkoutResponse
                                      .data!
                                      .orders!
                                      .first
                                      .paymentType ==
                                  'cash_on_delivery'
                              ? context.locale.cash
                              : context.locale.creditCard,
                        ),
                        RecieptLabelModel(
                          title: context.locale.paymentStatus,
                          value: checkoutResponse
                              .data!
                              .orders!
                              .first
                              .deliveryStatus!,
                        ),
                        RecieptLabelModel(
                          title: context.locale.amount,
                          value: checkoutResponse
                              .data!
                              .orders!
                              .first
                              .orderTotal!
                              .toString(),
                        ),
                        RecieptLabelModel(
                          title: context.locale.discount,
                          value: '0.00 ج.م',
                        ),
                        RecieptLabelModel(
                          title: context.locale.shipping,
                          value: '85.00 ج.م',
                        ),
                        RecieptLabelModel(
                          title: context.locale.totalAmount,
                          value:
                              '${checkoutResponse.data!.orders!.first.orderTotal! + 85} ج.م',
                        ),
                      ],
                    ),
                    DottedLine(),
                    20.toHeight.verticalSpace,
                    Text(
                      context.locale.thanksforShoppingWithus,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 16.toFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          20.toHeight.verticalSpace,
          AppButton(
            label: 'done',
            onPressed: () {
              context.read<CartCountCubit>().reset();
              context.replaceRoute(const HomeBaseRoute());
            },
            width: double.infinity,
          ),
          10.toHeight.verticalSpace,
        ],
      ),
    );
  }
}
