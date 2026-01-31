import 'package:json_annotation/json_annotation.dart';
part 'product_detailes_stock.g.dart';

@JsonSerializable()
class ProductDetailesStock {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'product_id')
  int? productId;
  @JsonKey(name: 'variant')
  String? variant;
  @JsonKey(name: 'sku')
  String? sku;
  @JsonKey(name: 'price')
  int? price;
  @JsonKey(name: 'qty')
  int? qty;
  @JsonKey(name: 'image')
  dynamic image;
  @JsonKey(name: 'photos')
  dynamic photos;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  DateTime? updatedAt;
  @JsonKey(name: 'width')
  dynamic width;

  ProductDetailesStock({
    this.id,
    this.productId,
    this.variant,
    this.sku,
    this.price,
    this.qty,
    this.image,
    this.photos,
    this.createdAt,
    this.updatedAt,
    this.width,
  });

  factory ProductDetailesStock.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailesStockFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailesStockToJson(this);
  ProductDetailesStock copyWith({
    int? id,
    int? productId,
    String? variant,
    String? sku,
    int? price,
    int? qty,
    dynamic image,
    dynamic photos,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic width,
  }) {
    return ProductDetailesStock(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      variant: variant ?? this.variant,
      sku: sku ?? this.sku,
      price: price ?? this.price,
      qty: qty ?? this.qty,
      image: image ?? this.image,
      photos: photos ?? this.photos,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      width: width ?? this.width,
    );
  }
}
