part of 'home_cubit.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.loading() = _Loading;
  const factory HomeState.success({
    required CategoryModel categories,
    required ProductModel products,
    required Sliders sliders,
  }) = _Success;
  const factory HomeState.failed({required String message}) = _Failed;
}
