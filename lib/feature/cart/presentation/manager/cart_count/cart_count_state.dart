part of 'cart_count_cubit.dart';

@freezed
abstract class CartCountState with _$CartCountState {
  const factory CartCountState.initial() = _Initial;
  const factory CartCountState.loading() = _Loading;
  const factory CartCountState.success({required int count}) = _Success;
  const factory CartCountState.failed({required String message}) = _Failed;
}
