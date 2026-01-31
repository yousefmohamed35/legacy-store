import 'package:json_annotation/json_annotation.dart';

part 'cart_product.g.dart';

@JsonSerializable()
class CartProduct {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'thumbnail_img')
  String? thumbnailImg;

  CartProduct({this.id, this.name, this.thumbnailImg});

  factory CartProduct.fromJson(Map<String, dynamic> json) =>
      _$CartProductFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductToJson(this);

  CartProduct copyWith({int? id, String? name, String? thumbnailImg}) {
    return CartProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      thumbnailImg: thumbnailImg ?? this.thumbnailImg,
    );
  }
}
