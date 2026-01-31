import 'package:json_annotation/json_annotation.dart';

part 'product_datum.g.dart';

@JsonSerializable()
class ProductDatum {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'photos')
  List<String>? photos;
  @JsonKey(name: 'thumbnail_image')
  String? thumbnailImage;
  @JsonKey(name: 'base_price')
  int? basePrice;
  @JsonKey(name: 'discount')
  int? discount;
  @JsonKey(name: 'discount_type')
  String? discountType;

  ProductDatum({
    this.id,
    this.name,
    this.photos,
    this.thumbnailImage,
    this.basePrice,
    this.discount,
    this.discountType,
  });

  factory ProductDatum.fromJson(Map<String, dynamic> json) =>
      _$ProductDatumFromJson(json);
  Map<String, dynamic> toJson() => _$ProductDatumToJson(this);

  ProductDatum copyWith({
    int? id,
    String? name,
    List<String>? photos,
    String? thumbnailImage,
    int? basePrice,
    int? discount,
    String? discountType,
  }) {
    return ProductDatum(
      id: id ?? this.id,
      name: name ?? this.name,
      photos: photos ?? this.photos,
      thumbnailImage: thumbnailImage ?? this.thumbnailImage,
      basePrice: basePrice ?? this.basePrice,
      discount: discount ?? this.discount,
      discountType: discountType ?? this.discountType,
    );
  }
}
