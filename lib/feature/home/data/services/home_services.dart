import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../models/category_model/category_model.dart';
import '../models/product_model/product_model.dart';
import '../models/sliders/sliders.dart';

part 'home_services.g.dart';

@RestApi()
@lazySingleton
abstract class HomeServices {
  @factoryMethod
  factory HomeServices(Dio dio) => _HomeServices(dio);

  @GET('/categories')
  Future<CategoryModel> getCategories();

  @GET('/products')
  Future<ProductModel> getProducts({@Query('page') int? page});

  @GET('/products/search')
  Future<ProductModel> getProductsBySearch({
    @Query('page') int? page,
    @Body() Map<String, dynamic>? search,
  });
  @GET('/products/category/{id}')
  Future<ProductModel> getProductsByCategory({
    @Path('id') required int id,
    @Query('page') int? page,
  });

  @GET('/slider')
  Future<Sliders> getSliders();
}
