part of 'checkout_cubit.dart';

@freezed
class CheckoutState with _$CheckoutState {
  const CheckoutState._();

  // Initial state
  const factory CheckoutState.initial({
    UserInfoModel? userInfo,
    AddressInfoModel? addressInfo,
    PaymentInfo? paymentInfo,
  }) = _Initial;

  // Loading state
  const factory CheckoutState.loading({
    required UserInfoModel? userInfo,
    required AddressInfoModel? addressInfo,
    required PaymentInfo? paymentInfo,
  }) = _Loading;

  const factory CheckoutState.success({required CheckoutResponseModel data}) =
      _Success;

  // Error state
  const factory CheckoutState.error({required String message}) = _Error;

  // Data updated state
  const factory CheckoutState.dataUpdated({
    UserInfoModel? userInfo,
    AddressInfoModel? addressInfo,
    PaymentInfo? paymentInfo,
  }) = _DataUpdated;

  const factory CheckoutState.successCart({required String htmlData}) =
      _SuccessCart;
  // Custom getters
  bool get isDataComplete {
    return when(
      initial: (userInfo, addressInfo, paymentInfo) =>
          userInfo != null && addressInfo != null && paymentInfo != null,
      loading: (userInfo, addressInfo, paymentInfo) =>
          userInfo != null && addressInfo != null && paymentInfo != null,
      success: (_) => true,
      successCart: (_) => true,
      error: (message) => true,
      dataUpdated: (userInfo, addressInfo, paymentInfo) =>
          userInfo != null && addressInfo != null && paymentInfo != null,
    );
  }

  UserInfoModel? get userInfo => when(
    initial: (userInfo, _, __) => userInfo,
    loading: (userInfo, _, __) => userInfo,
    success: (_) => null,
    successCart: (_) => null,
    error: (_) => null,
    dataUpdated: (userInfo, _, __) => userInfo,
  );

  AddressInfoModel? get addressInfo => when(
    initial: (_, addressInfo, __) => addressInfo,
    loading: (_, addressInfo, __) => addressInfo,
    success: (_) => null,
    successCart: (_) => null,
    error: (_) => null,
    dataUpdated: (_, addressInfo, __) => addressInfo,
  );

  PaymentInfo? get paymentInfo => when(
    initial: (_, __, paymentInfo) => paymentInfo,
    loading: (_, __, paymentInfo) => paymentInfo,
    success: (_) => null,
    successCart: (_) => null,
    error: (_) => null,
    dataUpdated: (_, __, paymentInfo) => paymentInfo,
  );
}
