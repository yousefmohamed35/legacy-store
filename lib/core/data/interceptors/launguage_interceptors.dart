import 'package:dio/dio.dart';

import '../../../di/injection_container.dart';
import '../../constants/cache_keys.dart';
import '../data_sources/cache_helper.dart';

class LanguageInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final locale = await locater<CacheHelper>().get(CacheKeys.locale);
    var currentLanguage = "en";
    if (locale != null) {
      currentLanguage = locale.split('_').first;
    }

    final newHeaders = Map.fromEntries([
      ...options.headers.entries,
      MapEntry('Accept-Language', currentLanguage),
    ]);
    handler.next(options.copyWith(headers: newHeaders));
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }
}
