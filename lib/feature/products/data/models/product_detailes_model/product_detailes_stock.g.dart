// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detailes_stock.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDetailesStock _$ProductDetailesStockFromJson(
  Map<String, dynamic> json,
) => ProductDetailesStock(
  id: (json['id'] as num?)?.toInt(),
  productId: (json['product_id'] as num?)?.toInt(),
  variant: json['variant'] as String?,
  sku: json['sku'] as String?,
  price: (json['price'] as num?)?.toInt(),
  qty: (json['qty'] as num?)?.toInt(),
  image: json['image'],
  photos: json['photos'],
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  width: json['width'],
);

Map<String, dynamic> _$ProductDetailesStockToJson(
  ProductDetailesStock instance,
) => <String, dynamic>{
  'id': instance.id,
  'product_id': instance.productId,
  'variant': instance.variant,
  'sku': instance.sku,
  'price': instance.price,
  'qty': instance.qty,
  'image': instance.image,
  'photos': instance.photos,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'width': instance.width,
};
