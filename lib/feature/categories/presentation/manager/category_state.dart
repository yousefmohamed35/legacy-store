part of 'category_cubit.dart';

@freezed
abstract class CategoryState with _$CategoryState {
  const factory CategoryState.initial() = _Initial;
  const factory CategoryState.loading() = _Loading;
  const factory CategoryState.success({required CategoryModel categories}) =
      _Success;
  const factory CategoryState.failed({required String message}) = _Failed;
}
