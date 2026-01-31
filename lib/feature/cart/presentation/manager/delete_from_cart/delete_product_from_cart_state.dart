part of 'delete_product_from_cart_cubit.dart';

@freezed
abstract class DeleteProductFromCartState with _$DeleteProductFromCartState {
  const factory DeleteProductFromCartState.initial() = _Initial;
  const factory DeleteProductFromCartState.loading() = _Loading;
  const factory DeleteProductFromCartState.success() = _Success;
  const factory DeleteProductFromCartState.failed({required String message}) =
      _Failed;
}
