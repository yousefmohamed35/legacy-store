part of 'setting_cubit.dart';

@freezed
abstract class SettingState with _$SettingState {
  const factory SettingState.initial() = _Initial;
  const factory SettingState.loading() = _Loading;
  const factory SettingState.loaded({required SettingModel settingModel}) =
      _Loaded;
  const factory SettingState.error({required String message}) = _Error;
}
