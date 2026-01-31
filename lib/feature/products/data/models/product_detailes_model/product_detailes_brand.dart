import 'package:json_annotation/json_annotation.dart';

part 'product_detailes_brand.g.dart';

@JsonSerializable()
class ProductDetailesBrand {
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'logo')
  String? logo;

  ProductDetailesBrand({this.name, this.logo});

  factory ProductDetailesBrand.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailesBrandFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailesBrandToJson(this);

  ProductDetailesBrand copyWith({String? name, String? logo}) {
    return ProductDetailesBrand(
      name: name ?? this.name,
      logo: logo ?? this.logo,
    );
  }
}
