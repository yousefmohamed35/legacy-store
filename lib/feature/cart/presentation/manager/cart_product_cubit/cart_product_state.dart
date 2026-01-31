part of 'cart_product_cubit.dart';

@freezed
abstract class CartProductState with _$CartProductState {
  const factory CartProductState.initial() = _Initial;
  const factory CartProductState.loading() = _Loading;
  const factory CartProductState.success({
    required List<CartProductDatum> data,
  }) = _Success;
  const factory CartProductState.failed({required String message}) = _Failed;
}
