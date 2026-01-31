import 'package:legacy_store/feature/checkout/data/models/checkout_response_model/checkout_response_model.dart';
import 'package:legacy_store/feature/checkout/data/models/copoun_request.dart';
import 'package:legacy_store/feature/checkout/data/models/copoun_response_model/copoun_response_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../models/checkout_request.dart';
import '../models/state_list_response/generic_dropdown_list_model.dart';
part 'checkout_services.g.dart';

@RestApi()
@lazySingleton
abstract class CheckoutServices {
  @factoryMethod
  factory CheckoutServices(Dio dio) => _CheckoutServices(dio);

  @GET('/countries')
  Future<GenericDropdownListModel> getCountryList();

  @GET('/states-by-country/{countryId}')
  Future<GenericDropdownListModel> getStateList(
    @Path('countryId') int countryId,
  );

  @GET('/cities-by-state/{stateId}')
  Future<GenericDropdownListModel> getCityList(@Path('stateId') int stateId);

  @POST('/checkout/payment')
  Future<CheckoutResponseModel> checkout(@Body() CheckoutRequest request);

  @POST('/checkout/payment')
  @Extra({'contentType': 'text/html'})
  Future<HttpResponse<String>> checkoutWithCart(
    @Body() CheckoutRequest request,
  );

  @POST('/checkout/apply_coupon_code')
  Future<CopounResponseModel> applyCouponCode(@Body() CopounRequest request);
}
