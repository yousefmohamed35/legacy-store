import 'package:json_annotation/json_annotation.dart';

part 'product_detailes_category.g.dart';

@JsonSerializable()
class ProductDetailesCategory {
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'banner')
  String? banner;
  @JsonKey(name: 'icon')
  dynamic icon;

  ProductDetailesCategory({this.name, this.banner, this.icon});

  factory ProductDetailesCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailesCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailesCategoryToJson(this);

  ProductDetailesCategory copyWith({
    String? name,
    String? banner,
    dynamic icon,
  }) {
    return ProductDetailesCategory(
      name: name ?? this.name,
      banner: banner ?? this.banner,
      icon: icon ?? this.icon,
    );
  }
}
