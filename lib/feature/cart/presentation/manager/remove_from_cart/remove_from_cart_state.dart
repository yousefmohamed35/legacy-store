part of 'remove_from_cart_cubit.dart';

@freezed
abstract class RemoveFromCartState with _$RemoveFromCartState {
  const factory RemoveFromCartState.initial() = _Initial;
  const factory RemoveFromCartState.loading() = _Loading;
  const factory RemoveFromCartState.success({ String? message}) = _Success;
  const factory RemoveFromCartState.failed({required String message}) = _Failed;
}
