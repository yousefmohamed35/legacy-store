import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/data/data_sources/utiles.dart';
import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../core/data/error/failure/failure.dart';
import '../../../../generated/l10n.dart';
import '../models/setting_model/setting_model.dart';
import '../services/setting_services.dart';

@lazySingleton
class SettingsRepo {
  final SettingServices _settingServices;

  SettingsRepo(this._settingServices);

  Future<Either<Failure, SettingModel>> getSettings() async {
    try {
      final response = await resolveOrThrow(
        () => _settingServices.getSettings(),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
