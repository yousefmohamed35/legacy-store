part of 'copound_cubit.dart';

@freezed
abstract class CopoundState with _$CopoundState {
  const factory CopoundState.initial() = _Initial;
  const factory CopoundState.loading() = _Loading;
  const factory CopoundState.success({required CopounResponseModel copounResponseModel}) = _Success;
  const factory CopoundState.failure({required String message}) = _Failure;
}
