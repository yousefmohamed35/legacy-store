import 'dart:developer';

import 'package:legacy_store/core/data/error/failure/failure.dart';
import 'package:legacy_store/feature/checkout/data/mapper/drop_down_item_response_mapper.dart';
import 'package:legacy_store/feature/checkout/data/services/checkout_services.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/cache_keys.dart';
import '../../../../core/data/data_sources/cache_helper.dart';
import '../../../../core/data/data_sources/utiles.dart';
import '../../../../core/data/error/exception/application_exception.dart';
import '../../../../core/data/error/failure/client_failure.dart';
import '../../../../core/presentation/widgets/drop_downs/drop_down_item.dart';
import '../../../../di/injection_container.dart';
import '../../../../generated/l10n.dart';
import '../models/checkout_request.dart';
import '../models/checkout_response_model/checkout_response_model.dart';
import '../models/copoun_request.dart';
import '../models/copoun_response_model/copoun_response_model.dart';

@lazySingleton
class CheckoutRepo {
  final CheckoutServices _checkoutServices;

  CheckoutRepo(this._checkoutServices);

  Future<Either<Failure, List<GenericDropdownMenuItem>>> getCountries() async {
    try {
      final response = await resolveOrThrow(
        () => _checkoutServices.getCountryList(),
      );
      final list = (response.data ?? []).map((e) => e.toEntity()).toList();
      return Right(list);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, List<GenericDropdownMenuItem>>> getStateList(
    int countryId,
  ) async {
    try {
      final response = await resolveOrThrow(
        () => _checkoutServices.getStateList(countryId),
      );
      final list = (response.data ?? []).map((e) => e.toEntity()).toList();
      return Right(list);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, List<GenericDropdownMenuItem>>> getCityList(
    int stateId,
  ) async {
    try {
      final response = await resolveOrThrow(
        () => _checkoutServices.getCityList(stateId),
      );
      final list = (response.data ?? []).map((e) => e.toEntity()).toList();
      return Right(list);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, CheckoutResponseModel>> checkout(
    CheckoutRequest request,
  ) async {
    try {
      final userId = await locater<CacheHelper>().get(CacheKeys.userId);
      request = request.copyWith(tempUserId: userId);
      final response = await resolveOrThrow(
        () => _checkoutServices.checkout(request),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, String>> checkoutWithCart(
    CheckoutRequest request,
  ) async {
    try {
      final userId = await locater<CacheHelper>().get(CacheKeys.userId);
      request = request.copyWith(tempUserId: userId);
      final response = await resolveOrThrow(
        () => _checkoutServices.checkoutWithCart(request),
      );
      log('Checkout response: ${response.data}');
      return Right(response.data);
    } on ApplicationException catch (e) {
      log('e.toString(): ${e.toString()}');
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      log('e.toString(): ${e.toString()}');
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }

  Future<Either<Failure, CopounResponseModel>> applyCouponCode(
    CopounRequest request,
  ) async {
    try {
      final userId = await locater<CacheHelper>().get(CacheKeys.userId);
      final copounRequest = request.copyWith(tempUserId: userId);
      final response = await resolveOrThrow(
        () => _checkoutServices.applyCouponCode(copounRequest),
      );
      return Right(response);
    } on ApplicationException catch (e) {
      return Left(await dioExceptionsDecoder(e));
    } catch (e) {
      return Left(ClientFailure.unknown(message: S.current.somethingWentWrong));
    }
  }
}
