import 'package:legacy_store/core/data/data_sources/utiles.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../core/data/error/failure/failure.dart';
import '../../../../generated/l10n.dart';
import '../../../home/data/models/product_model/product_model.dart';
import '../models/product_detailes_model/product_detailes_model.dart';
import '../service/product_services.dart';

@lazySingleton
class ProductRepo {
  final ProductServices _productServices;
  ProductRepo(this._productServices);

  Future<Either<Failure, ProductDetailesModel>> getProductDetails({
    required int id,
  }) async {
    try {
      final response = await resolveOrThrow(
        () => _productServices.getProductDetails(id),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, ProductModel>> getRelatedProducts({
    int? page,
    required int id,
  }) async {
    try {
      final response = await resolveOrThrow(
        () => _productServices.getRelatedProducts(page: page, id: id),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
