import 'package:legacy_store/core/data/models/generic_api_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
part 'splash_services.g.dart';

@RestApi()
@lazySingleton
abstract class SplashServices {
  @factoryMethod
  factory SplashServices(Dio dio) => _SplashServices(dio);

  @GET('/temp-user-id')
  Future<GenericApiResponseModel> getTempUserId();
}
