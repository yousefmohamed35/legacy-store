import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/cache_keys.dart';
import '../../../../core/data/data_sources/cache_helper.dart';
import '../../../../di/injection_container.dart';
import '../../data/repo/splash_repo.dart';

part 'user_id_state.dart';
part 'user_id_cubit.freezed.dart';

@injectable
class UserIdCubit extends Cubit<UserIdState> {
  final SplashRepo _splashServices;
  UserIdCubit(this._splashServices) : super(UserIdState.initial());

  Future<void> getTempUserId() async {
    emit(const UserIdState.loading());
    final cache = locater<CacheHelper>();
    await cache.has(CacheKeys.userId).then((hasToken) async {
      if (hasToken) {
        await cache.get(CacheKeys.userId).then((value) async {
          log(value);
          emit(UserIdState.loaded());
        });
      } else {
        final result = await _splashServices.getTempUserId();
        log(result.toString());
        result.fold(
          (failed) => emit(UserIdState.error(message: failed.message)),
          (response) {
            cache.put(CacheKeys.userId, response);
            emit(UserIdState.loaded());
          },
        );
      }
    });
  }
}
