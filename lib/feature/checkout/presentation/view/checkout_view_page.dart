import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/feature/checkout/presentation/manager/checkout_cubit/checkout_cubit.dart';
import 'package:legacy_store/feature/checkout/presentation/manager/copoun_cubit/copound_cubit.dart';
import 'package:legacy_store/feature/checkout/presentation/view/widgets/checkout_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/injection_container.dart';

@RoutePage()
class CheckoutViewPage extends StatelessWidget {
  const CheckoutViewPage({
    super.key,
    required this.totalAmount,
    required this.discount,
  });
  final double totalAmount;
  final double discount;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CheckoutCubit>(
          create: (context) => locater<CheckoutCubit>(),
        ),
        BlocProvider(create: (context) => locater<CopoundCubit>()),
      ],

      child: Scaffold(
        appBar: AppBar(
          title: Text(context.locale.checkout),
          backgroundColor: AppColors.secondaryLight,
        ),
        body: SafeArea(
          child: CheckoutViewBody(totalAmount: totalAmount, discount: discount),
        ),
      ),
    );
  }
}
