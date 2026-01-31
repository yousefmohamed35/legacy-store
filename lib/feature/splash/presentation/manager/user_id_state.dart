part of 'user_id_cubit.dart';

@freezed
abstract class UserIdState with _$UserIdState {
  const factory UserIdState.initial() = _Initial;
  const factory UserIdState.loading() = _Loading;
  const factory UserIdState.loaded() = _Loaded;
  const factory UserIdState.error({required String message}) = _Error;
}
