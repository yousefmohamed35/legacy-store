import 'dart:developer';

import 'package:legacy_store/feature/checkout/data/models/address_info_model.dart';
import 'package:legacy_store/feature/checkout/data/models/user_info_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../data/models/checkout_request.dart';
import '../../../data/models/checkout_response_model/checkout_response_model.dart';
import '../../../data/models/payment_info.dart';
import '../../../data/repo/checkout_repo.dart';

part 'checkout_state.dart';
part 'checkout_cubit.freezed.dart';

@injectable
class CheckoutCubit extends Cubit<CheckoutState> {
  final CheckoutRepo _checkoutRepo;
  CheckoutCubit(this._checkoutRepo) : super(const CheckoutState.initial());
  UserInfoModel? _cachedUserInfo;
  AddressInfoModel? _cachedAddressInfo;
  PaymentInfo? _cachedPaymentInfo;

  void saveUserInfo(UserInfoModel userInfo) {
    _cachedUserInfo = userInfo;

    emit(
      CheckoutState.dataUpdated(
        userInfo: userInfo,
        addressInfo: _cachedAddressInfo,
        paymentInfo: _cachedPaymentInfo,
      ),
    );
  }

  void saveAddressInfo(AddressInfoModel addressInfo) {
    _cachedAddressInfo = addressInfo;

    emit(
      CheckoutState.dataUpdated(
        userInfo: _cachedUserInfo,
        addressInfo: addressInfo,
        paymentInfo: _cachedPaymentInfo,
      ),
    );
  }

  void savePaymentInfo(PaymentInfo paymentInfo) {
    _cachedPaymentInfo = paymentInfo;

    emit(
      CheckoutState.dataUpdated(
        userInfo: _cachedUserInfo,
        addressInfo: _cachedAddressInfo,
        paymentInfo: paymentInfo,
      ),
    );
  }

  Future<void> completeCheckout() async {
    emit(
      CheckoutState.loading(
        userInfo: _cachedUserInfo,
        addressInfo: _cachedAddressInfo,
        paymentInfo: _cachedPaymentInfo,
      ),
    );
    // if (!_cachedPaymentInfo!.paymentOption.toLowerCase().contains('card')) {
    //   return completeCheckoutWithCart();
    // }

    final result = await _checkoutRepo.checkout(
      CheckoutRequest(
        name: _cachedUserInfo!.name,
        email: _cachedUserInfo!.email,
        phone: _cachedUserInfo!.phone,
        address: _cachedAddressInfo!.address,
        countryId: _cachedAddressInfo!.countryId,
        stateId: _cachedAddressInfo!.stateId,
        cityId: _cachedAddressInfo!.cityId,
        paymentOption: _cachedPaymentInfo!.paymentOption,
      ),
    );
    result.fold(
      (fail) => emit(CheckoutState.error(message: fail.message)),
      (success) => emit(CheckoutState.success(data: success)),
    );
    _cachedUserInfo = null;
    _cachedAddressInfo = null;
    _cachedPaymentInfo = null;
  }

  Future<void> completeCheckoutWithCart() async {
    emit(
      CheckoutState.loading(
        userInfo: _cachedUserInfo,
        addressInfo: _cachedAddressInfo,
        paymentInfo: _cachedPaymentInfo,
      ),
    );

    final result = await _checkoutRepo.checkoutWithCart(
      CheckoutRequest(
        name: _cachedUserInfo!.name,
        email: _cachedUserInfo!.email,
        phone: _cachedUserInfo!.phone,
        address: _cachedAddressInfo!.address,
        countryId: _cachedAddressInfo!.countryId,
        stateId: _cachedAddressInfo!.stateId,
        cityId: _cachedAddressInfo!.cityId,
        paymentOption: _cachedPaymentInfo!.paymentOption,
      ),
    );
    result.fold((fail) {
      return emit(CheckoutState.error(message: fail.message));
    }, (success) => emit(CheckoutState.successCart(htmlData: success)));
    // _cachedUserInfo = null;
    // _cachedAddressInfo = null;
    // _cachedPaymentInfo = null;
  }

  // Reset
  void resetCheckout() {
    _cachedUserInfo = null;
    _cachedAddressInfo = null;
    _cachedPaymentInfo = null;
    emit(const CheckoutState.initial());
  }

  // Clear error
  void clearError() {
    emit(
      CheckoutState.dataUpdated(
        userInfo: _cachedUserInfo,
        addressInfo: _cachedAddressInfo,
        paymentInfo: _cachedPaymentInfo,
      ),
    );
  }

  // Getters للـ cached data
  UserInfoModel? get userInfo => _cachedUserInfo;
  AddressInfoModel? get addressInfo => _cachedAddressInfo;
  PaymentInfo? get paymentInfo => _cachedPaymentInfo;
}
