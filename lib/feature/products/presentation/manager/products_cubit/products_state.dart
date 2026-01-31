part of 'products_cubit.dart';

@freezed
abstract class ProductsState with _$ProductsState {
  const factory ProductsState.initial() = _Initial;
  const factory ProductsState.loading() = _Loading;
  const factory ProductsState.success({
    required List<ProductDatum> data,
    required bool hasMore,
  }) = _Success;
  const factory ProductsState.failed({required String message}) = _Failed;
}
