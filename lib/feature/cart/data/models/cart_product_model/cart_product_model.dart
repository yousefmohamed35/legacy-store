import 'package:json_annotation/json_annotation.dart';

import 'cart_product_datum.dart';
part 'cart_product_model.g.dart';

@JsonSerializable()
class CartProductModel {
  @JsonKey(name: 'data')
  List<CartProductDatum>? data;

  CartProductModel({this.data});

  factory CartProductModel.fromJson(Map<String, dynamic> json) =>
      _$CartProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductModelToJson(this);

  CartProductModel copyWith({List<CartProductDatum>? data}) {
    return CartProductModel(data: data ?? this.data);
  }
}
