import 'package:legacy_store/core/data/error/failure/failure.dart';
import 'package:legacy_store/feature/subscribe/data/models/subscription_request_model.dart';
import 'package:legacy_store/feature/subscribe/data/services/subscription_services.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/data/data_sources/utiles.dart';
import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../generated/l10n.dart';

@lazySingleton
class SubscriptionRepo {
  final SubscriptionServices _subscriptionServices;

  SubscriptionRepo(this._subscriptionServices);

  Future<Either<Failure, void>> subscribe({
    required SubscriptionRequestModel subscriptionRequestModel,
  }) async {
    try {
      final response = await resolveOrThrow(
        () => _subscriptionServices.subscribe(
          subscriptionRequestModel: subscriptionRequestModel,
        ),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
