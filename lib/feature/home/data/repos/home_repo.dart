import 'package:legacy_store/core/data/data_sources/utiles.dart';
import 'package:legacy_store/core/data/error/failure/failure.dart';
import 'package:legacy_store/feature/home/data/services/home_services.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../generated/l10n.dart';
import '../models/category_model/category_model.dart';
import '../models/product_model/product_model.dart';
import '../models/sliders/sliders.dart';

@lazySingleton
class HomeRepo {
  final HomeServices _homeServices;

  HomeRepo(this._homeServices);

  Future<Either<Failure, CategoryModel>> getCategories() async {
    try {
      final response = await resolveOrThrow(
        () => _homeServices.getCategories(),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, ProductModel>> getProducts({int? page}) async {
    try {
      final response = await resolveOrThrow(
        () => _homeServices.getProducts(page: page),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, ProductModel>> getProductsBySearch({
    int? page,
    String? search,
  }) async {
    try {
      final response = await resolveOrThrow(
        () => _homeServices.getProductsBySearch(
          page: page,
          search: {'key': search ?? ''},
        ),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, ProductModel>> getProductsByCategory({
    int? page,
    required int id,
  }) async {
    try {
      final response = await resolveOrThrow(
        () => _homeServices.getProductsByCategory(page: page, id: id),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, Sliders>> getSliders() async {
    try {
      final response = await resolveOrThrow(() => _homeServices.getSliders());
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
