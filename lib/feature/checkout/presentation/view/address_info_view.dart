import 'package:legacy_store/di/injection_container.dart';
import 'package:legacy_store/feature/checkout/presentation/manager/dropdown_list_cubit/dropdown_list_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/address_info_view_body.dart';

class AddressInfoView extends StatelessWidget {
  const AddressInfoView({
    super.key,
    required this.formKey,
    required this.onValidate,
    required this.onValidationSuccess,
  });
  final GlobalKey<FormState> formKey;
  final Function(VoidCallback) onValidate;
  final VoidCallback onValidationSuccess;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<DropdownListCubit>()..getCountries(),
      child: SingleChildScrollView(
        child: AddressInfoViewBody(
          formKey: formKey,
          onValidate: onValidate,
          onValidationSuccess: onValidationSuccess,
        ),
      ),
    );
  }
}
