// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDatum _$ProductDatumFromJson(Map<String, dynamic> json) => ProductDatum(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  photos: (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList(),
  thumbnailImage: json['thumbnail_image'] as String?,
  basePrice: (json['base_price'] as num?)?.toInt(),
  discount: (json['discount'] as num?)?.toInt(),
  discountType: json['discount_type'] as String?,
);

Map<String, dynamic> _$ProductDatumToJson(ProductDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photos': instance.photos,
      'thumbnail_image': instance.thumbnailImage,
      'base_price': instance.basePrice,
      'discount': instance.discount,
      'discount_type': instance.discountType,
    };
