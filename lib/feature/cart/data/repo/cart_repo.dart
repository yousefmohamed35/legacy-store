import 'dart:developer';

import 'package:legacy_store/core/data/data_sources/utiles.dart';
import 'package:legacy_store/core/data/error/failure/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/cache_keys.dart';
import '../../../../core/data/data_sources/cache_helper.dart';
import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../di/injection_container.dart';
import '../../../../generated/l10n.dart';
import '../models/add_to_cart_model.dart';
import '../models/cart_product_model/cart_product_model.dart';
import '../services/cart_services.dart';

@lazySingleton
class CartRepo {
  final CartServices _cartServices;
  CartRepo(this._cartServices);

  Future<Either<Failure, String>> addToCart(AddToCartModel body) async {
    try {
      final userId = await locater<CacheHelper>().get(CacheKeys.userId);
      final bodyModel = body.copyWith(tempUserId: userId);
      final response = await resolveOrThrow(
        () => _cartServices.addToCart(bodyModel),
      );
      log('Add to cart response message: ${response.message}');
      return Right(response.message!);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, CartProductModel>> getCartProducts() async {
    try {
      final userId = await locater<CacheHelper>().get(CacheKeys.userId);

      final response = await resolveOrThrow(
        () => _cartServices.getCartProducts(userId),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, void>> deleteProduct({
    required int cartId,
    required String productId,
  }) async {
    try {
      final body = {"id": productId};
      await resolveOrThrow(() => _cartServices.deleteProduct(cartId, body));
      return const Right(null);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
