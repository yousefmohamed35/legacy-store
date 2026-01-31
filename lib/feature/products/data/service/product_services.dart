import 'package:legacy_store/feature/products/data/models/product_detailes_model/product_detailes_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../home/data/models/product_model/product_model.dart';
part 'product_services.g.dart';

@RestApi()
@lazySingleton
abstract class ProductServices {
  @factoryMethod
  factory ProductServices(Dio dio) => _ProductServices(dio);
  @GET('/products/{id}')
  Future<ProductDetailesModel> getProductDetails(@Path('id') int id);

  @GET('/products/related/{id}')
  Future<ProductModel> getRelatedProducts({
    @Path('id') required int id,
    @Query('page') int? page,
  });
}
