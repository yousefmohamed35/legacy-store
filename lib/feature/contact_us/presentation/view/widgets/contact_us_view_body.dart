import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/buttons/app_button.dart';
import 'package:legacy_store/core/presentation/widgets/text_fields/email_text_field.dart';
import 'package:legacy_store/core/presentation/widgets/text_fields/generic_text_field.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:legacy_store/feature/contact_us/data/models/contact_us_request_model.dart';
import 'package:legacy_store/feature/contact_us/presentation/manager/contact_us_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/presentation/widgets/loading_alert/loading_alert.dart';

class ContactUsViewBody extends StatefulWidget {
  const ContactUsViewBody({super.key});

  @override
  State<ContactUsViewBody> createState() => _ContactUsViewBodyState();
}

class _ContactUsViewBodyState extends State<ContactUsViewBody> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _nameController.dispose();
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
                      context.locale.messageUs,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontSize: 18.toFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    30.toHeight.verticalSpace,
                    GenericTextField(
                      controller: _nameController,
                      labelText: context.locale.fullName,
                      isRequired: true,
                      hint: context.locale.enterFullName,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    20.toHeight.verticalSpace,
                    EmailTextField(
                      controller: _emailController,
                      isRequired: true,
                    ),
                    20.toHeight.verticalSpace,
                    GenericTextField(
                      controller: _messageController,
                      labelText: context.locale.message,
                      isRequired: true,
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
            child: BlocConsumer<ContactUsCubit, ContactUsState>(
              listener: (context, state) {
                state.maybeWhen(
                  loading: () {
                    LoadingAlert.show(context);
                  },
                  success: () {
                    LoadingAlert.remove(context);
                    context.pushRoute(
                      SuccessRoute(
                        title: context.locale.thankYouForContactingUs,
                        onFinish: () {
                          context.pushAndPopAll(const HomeBaseRoute());
                        },
                      ),
                    );
                    _formKey.currentState!.reset();
                  },
                  error: (message) {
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
                      context.read<ContactUsCubit>().sendContactUsMessage(
                        contactUsRequest: ContactUsRequestModel(
                          name: _nameController.text,
                          email: _emailController.text,
                          message: _messageController.text,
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
