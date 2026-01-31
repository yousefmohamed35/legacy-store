import 'package:legacy_store/core/extension/api_response.dart';
import 'package:dio/dio.dart';
import '../../../../generated/l10n.dart';
import 'client_exception.dart';
import 'server_exception.dart';

abstract class ApplicationException implements Exception {}

class GenericApplicationException extends ApplicationException {
  final String? message;

  GenericApplicationException({required this.message});
}

void dioErrorDecoder(DioException e, String resourceName) {
  if (e.type == DioExceptionType.badResponse) {
    decodeResponseError(e, resourceName: resourceName);
  } else {
    throw ClientException.networkError(message: S.current.internetError);
  }
}

void decodeResponseError(DioException e, {String resourceName = ''}) {
  if (e.response?.statusCode.toString()[0] == "4") {
    decodeClientErrors(e, resourceName: resourceName);
  } else if (e.response?.statusCode.toString()[0] == "5") {
    decodeServerErrors(e);
  } else {
    throw GenericApplicationException(message: S.current.somethingWentWrong);
  }
}

void decodeServerErrors(DioException e) {
  switch (e.response?.statusCode) {
    case 500:
      throw ServerException.internalError(
        message: S.current.somethingWentWrong,
      );
    case 503:
      throw ServerException.serviceUnavailable(message: S.current.serviceError);
    default:
      throw ServerException.unknown(
        message: e.message ?? S.current.somethingWentWrong,
      );
  }
}

void decodeClientErrors(DioException e, {String resourceName = ''}) {
  switch (e.response?.statusCode) {
    case 401:
      throw const ClientException.unauthorizedAccess();
    case 403:
      throw ClientException.forbiddenAccess(
        message: S.current.forbiddenAccessError,
      );
    case 404:
      throw ClientException.resourceNotFound(
        resourceName: resourceName,
        message: S.current.contentError,
      );
    case 400:
      throw ClientException.badRequest(message: e.response!.toErrorMessage());
    case 406:
      throw ClientException.notAcceptable(
        message: e.response!.toErrorMessage(),
      );
    default:
      throw ClientException.unknown(message: S.current.somethingWentWrong);
  }
}
