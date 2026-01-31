import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/di/injection_container.dart';
import 'package:legacy_store/feature/contact_us/presentation/manager/contact_us_cubit.dart';
import 'package:legacy_store/feature/contact_us/presentation/view/widgets/contact_us_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ContactUsViewPage extends StatelessWidget {
  const ContactUsViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<ContactUsCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.locale.contactUs),
          backgroundColor: AppColors.primaryDark,
        ),
        body: SafeArea(top: false, child: const ContactUsViewBody()),
      ),
    );
  }
}
