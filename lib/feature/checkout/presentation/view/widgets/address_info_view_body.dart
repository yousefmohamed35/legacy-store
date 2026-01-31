import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/feature/checkout/data/models/address_info_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/presentation/widgets/drop_downs/generic_drop_down_button.dart';
import '../../../../../core/presentation/widgets/text_fields/generic_text_field.dart';
import '../../../../../di/injection_container.dart';
import '../../manager/checkout_cubit/checkout_cubit.dart';
import '../../manager/dropdown_list_cubit/dropdown_list_cubit.dart';

class AddressInfoViewBody extends StatefulWidget {
  const AddressInfoViewBody({
    super.key,
    required this.formKey,
    required this.onValidate,
    required this.onValidationSuccess,
  });

  final GlobalKey<FormState> formKey;
  final Function(VoidCallback) onValidate;
  final VoidCallback onValidationSuccess;

  @override
  State<AddressInfoViewBody> createState() => _AddressInfoViewBodyState();
}

class _AddressInfoViewBodyState extends State<AddressInfoViewBody> {
  late final DropdownListCubit _countriesCubit;
  late final DropdownListCubit _citiesCubit;
  late final DropdownListCubit _statesCubit;

  final TextEditingController _addressController = TextEditingController();

  // Variables لحفظ القيم المختارة
  String? _selectedCountry;
  String? _selectedState;
  String? _selectedCity;
  int _shippingCost = 0;

  @override
  void initState() {
    super.initState();
    widget.onValidate(_validate);

    _countriesCubit = locater<DropdownListCubit>()..getCountries();
    _statesCubit = locater<DropdownListCubit>();
    _citiesCubit = locater<DropdownListCubit>();
  }

  void _validate() {
    if (widget.formKey.currentState?.validate() ?? false) {
      // حفظ البيانات في الـ Cubit
      final addressInfo = AddressInfoModel(
        cost: _shippingCost,
        countryId: _selectedCountry!,
        stateId: _selectedState!,
        cityId: _selectedCity!,
        address: _addressController.text.trim(),
      );

      context.read<CheckoutCubit>().saveAddressInfo(addressInfo);
      widget.onValidationSuccess();
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    _countriesCubit.close();
    _statesCubit.close();
    _citiesCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: widget.formKey,
        child: Column(
          children: [
            BlocConsumer<DropdownListCubit, DropdownListState>(
              bloc: _countriesCubit,
              listener: (context, state) {
                state.maybeWhen(
                  orElse: () {},
                  failed: (msg) => context.showSnackBar(
                    message: msg,
                    state: SnackBarStates.error,
                  ),
                );
              },
              builder: (context, state) {
                return GenericDropDownButton(
                  hintText: context.locale.chooseCountry,
                  items: state.maybeWhen(
                    orElse: () => [],
                    success: (list) => list,
                  ),
                  labelText: context.locale.country,
                  isRequired: true,

                  onChanged: (value) async {
                    setState(() {
                      _selectedCountry = value.toString();
                      _selectedState = null;
                      _selectedCity = null;
                    });
                    if (value != null) {
                      await _statesCubit.getStateList(value);
                    }
                  },
                  isLoading: state.maybeWhen(
                    orElse: () => false,
                    loading: () => true,
                  ),
                );
              },
            ),
            20.toHeight.verticalSpace,
            BlocConsumer<DropdownListCubit, DropdownListState>(
              bloc: _statesCubit,
              listener: (_, state) {
                state.maybeWhen(
                  orElse: () {},
                  failed: (msg) => context.showSnackBar(
                    message: msg,
                    state: SnackBarStates.error,
                  ),
                );
              },
              builder: (context, state) {
                return GenericDropDownButton(
                  hintText: context.locale.chooseState,
                  items: state.maybeWhen(
                    orElse: () => [],
                    success: (list) => list,
                  ),
                  labelText: context.locale.state,
                  isRequired: true,

                  onChanged: (value) async {
                    setState(() {
                      _selectedState = value.toString();
                      _selectedCity = null;
                    });
                    if (value != null) {
                      await _citiesCubit.getCityList(value);
                    }
                  },
                  isLoading: state.maybeWhen(
                    orElse: () => false,
                    loading: () => true,
                  ),
                );
              },
            ),
            20.toHeight.verticalSpace,
            BlocConsumer<DropdownListCubit, DropdownListState>(
              bloc: _citiesCubit,
              listener: (context, state) {
                state.maybeWhen(
                  orElse: () {},
                  failed: (msg) => context.showSnackBar(
                    message: msg,
                    state: SnackBarStates.error,
                  ),
                );
              },
              builder: (context, state) {
                return GenericDropDownButton(
                  hintText: context.locale.chooseCity,
                  items: state.maybeWhen(
                    orElse: () => [],
                    success: (list) => list,
                  ),
                  labelText: context.locale.city,
                  isRequired: true,

                  onChanged: (value) {
                    if (value == null) return;

                    final cost = state.maybeWhen(
                      orElse: () => 0,
                      success: (list) {
                        final city = list
                            .where((e) => e.value == value)
                            .toList();
                        if (city.isEmpty) return 0;
                        return city.first.cost ?? 0;
                      },
                    );

                    setState(() {
                      _selectedCity = value.toString();
                      _shippingCost = cost;
                    });
                  },
                  isLoading: state.maybeWhen(
                    orElse: () => false,
                    loading: () => true,
                  ),
                );
              },
            ),
            20.toHeight.verticalSpace,
            GenericTextField(
              controller: _addressController,
              labelText: context.locale.address,
              hint: context.locale.enterAddress,
              isRequired: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
