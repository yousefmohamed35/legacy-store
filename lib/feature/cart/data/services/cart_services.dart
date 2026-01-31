import 'package:legacy_store/feature/cart/data/models/add_to_cart_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/data/models/generic_api_model.dart';
import '../models/cart_product_model/cart_product_model.dart';
part 'cart_services.g.dart';

@RestApi()
@lazySingleton
abstract class CartServices {
  @factoryMethod
  factory CartServices(Dio dio) => _CartServices(dio);

  @POST('/carts/add')
  Future<GenericApiResponseModel> addToCart(@Body() AddToCartModel body);
  @GET('/cart-summary/{userId}')
  Future<CartProductModel> getCartProducts(@Path('userId') String userId);
  @DELETE('/carts/delete/{cartId}')
  Future<GenericApiResponseModel> deleteProduct(
    @Path('cartId') int cartId,
    @Body() Map<String, dynamic> body,
  );
}
