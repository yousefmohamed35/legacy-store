import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/settings/data/repo/settings_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/setting_model/setting_model.dart';

part 'setting_state.dart';
part 'setting_cubit.freezed.dart';

@injectable
class SettingCubit extends Cubit<SettingState> {
  final SettingsRepo _settingsRepo;
  SettingCubit(this._settingsRepo) : super(SettingState.initial());
  Future<void> fetchSettings() async {
    emit(SettingState.loading());
    final result = await _settingsRepo.getSettings();
    result.fold(
      (failure) {
        emit(SettingState.error(message: failure.message));
      },
      (settingModel) {
        emit(SettingState.loaded(settingModel: settingModel));
      },
    );
  }
}
