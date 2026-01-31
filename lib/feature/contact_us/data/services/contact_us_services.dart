import 'package:legacy_store/feature/contact_us/data/models/contact_us_request_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
part 'contact_us_services.g.dart';

@RestApi()
@lazySingleton
abstract class ContactUsServices {
  @factoryMethod
  factory ContactUsServices(Dio dio) => _ContactUsServices(dio);

  @POST('/contact-us')
  Future<void> sendContactUsMessage(
    @Body() ContactUsRequestModel contactUsRequestModel,
  );
}
