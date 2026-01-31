import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/presentation/widgets/buttons/app_button.dart';
import '../../../../../core/presentation/widgets/loading_alert/loading_alert.dart';
import '../../../../../core/presentation/widgets/text_fields/email_text_field.dart';
import '../../../../../core/presentation/widgets/text_fields/generic_text_field.dart';
import '../../../../../core/services/navigation/app_router.dart';
import '../../../data/models/subscription_request_model.dart';
import '../../manager/subscription_cubit.dart';

class SubscriptionViewBody extends StatefulWidget {
  const SubscriptionViewBody({super.key});

  @override
  State<SubscriptionViewBody> createState() => _SubscriptionViewBodyState();
}

class _SubscriptionViewBodyState extends State<SubscriptionViewBody> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.locale.youCanSubscribeToOurNewsletter,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontSize: 18.toFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    30.toHeight.verticalSpace,
                    EmailTextField(
                      controller: _emailController,
                      isRequired: true,
                    ),
                    20.toHeight.verticalSpace,
                    GenericTextField(
                      controller: _messageController,
                      labelText: context.locale.message,
                      hasValidation: false,
                      maxLines: 6,
                      hint: context.locale.enterYourMessage,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BlocConsumer<SubscriptionCubit, SubscriptionState>(
              listener: (context, state) {
                state.maybeWhen(
                  loading: () {
                    LoadingAlert.show(context);
                  },
                  success: () {
                    LoadingAlert.remove(context);
                    context.pushRoute(
                      SuccessRoute(
                        title: context.locale.youHaveSuccessfullySubscribed,
                        onFinish: () {
                          context.pushAndPopAll(const HomeBaseRoute());
                        },
                      ),
                    );
                    _formKey.currentState!.reset();
                  },
                  failure: (message) {
                    LoadingAlert.remove(context);
                    context.showSnackBar(
                      message: message,
                      state: SnackBarStates.error,
                    );
                  },
                  orElse: () {
                    LoadingAlert.remove(context);
                  },
                );
              },
              builder: (context, state) {
                return AppButton(
                  label: context.locale.contactUs,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SubscriptionCubit>().subscribe(
                        subscriptionRequestModel: SubscriptionRequestModel(
                          subEmail: _emailController.text.trim(),
                          extraKey: _messageController.text.trim(),
                        ),
                      );
                    }
                  },
                  width: double.infinity,
                );
              },
            ),
          ),
          10.toHeight.verticalSpace,
        ],
      ),
    );
  }
}
