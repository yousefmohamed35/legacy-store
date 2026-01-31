import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/data/data_sources/utiles.dart';
import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../core/data/error/failure/failure.dart';
import '../../../../generated/l10n.dart';
import '../models/contact_us_request_model.dart';
import '../services/contact_us_services.dart';

@lazySingleton
class ContactUsRepo {
  final ContactUsServices _contactUsServices;

  ContactUsRepo(this._contactUsServices);

  Future<Either<Failure, void>> sendContactUsMessage(
    ContactUsRequestModel contactUsRequestModel,
  ) async {
    try {
      final response = await resolveOrThrow(
        () => _contactUsServices.sendContactUsMessage(contactUsRequestModel),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
