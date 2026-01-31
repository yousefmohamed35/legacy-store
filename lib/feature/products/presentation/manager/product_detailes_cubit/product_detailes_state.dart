part of 'product_detailes_cubit.dart';

@freezed
abstract class ProductDetailesState with _$ProductDetailesState {
  const factory ProductDetailesState.initial() = _Initial;
  const factory ProductDetailesState.loading() = _Loading;
  const factory ProductDetailesState.success({
    required ProductDetailesModel data,
  }) = _Success;
  const factory ProductDetailesState.failed({required String message}) =
      _Failed;
}
