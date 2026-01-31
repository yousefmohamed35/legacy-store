import 'package:legacy_store/feature/splash/data/services/splash_services.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/data/data_sources/utiles.dart';
import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../core/data/error/failure/failure.dart';
import '../../../../generated/l10n.dart';

@lazySingleton
class SplashRepo {
  final SplashServices _splashServices;

  SplashRepo(this._splashServices);

  Future<Either<Failure, String>> getTempUserId() async {
    try {
      final response = await resolveOrThrow(
        () => _splashServices.getTempUserId(),
      );
      return Right(response.data['temp-user-id']);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
