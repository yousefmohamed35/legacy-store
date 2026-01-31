import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/di/injection_container.dart';
import 'package:legacy_store/feature/subscribe/presentation/manager/subscription_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/subscription_view_body.dart';

@RoutePage()
class SubscriptionViewPage extends StatelessWidget {
  const SubscriptionViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<SubscriptionCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.locale.subscription),
          backgroundColor: AppColors.primaryDark,
        ),
        body: SafeArea(top: false, child: SubscriptionViewBody()),
      ),
    );
  }
}
