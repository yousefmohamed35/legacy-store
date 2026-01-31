part of 'add_to_cart_cubit.dart';

@freezed
abstract class AddToCartState with _$AddToCartState {
  const factory AddToCartState.initial() = _Initial;
  const factory AddToCartState.loading() = _Loading;
  const factory AddToCartState.success({required String message}) = _Success;
  const factory AddToCartState.failed({required String message}) = _Failed;
}
