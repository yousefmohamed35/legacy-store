// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detailes_datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDetailesDatum _$ProductDetailesDatumFromJson(
  Map<String, dynamic> json,
) => ProductDetailesDatum(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  addedBy: json['added_by'] as String?,
  category: json['category'] == null
      ? null
      : ProductDetailesCategory.fromJson(
          json['category'] as Map<String, dynamic>,
        ),
  brand: json['brand'] == null
      ? null
      : ProductDetailesBrand.fromJson(json['brand'] as Map<String, dynamic>),
  photos: (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList(),
  thumbnailImage: json['thumbnail_image'] as String?,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  colors: json['colors'] as List<dynamic>?,
  todaysDeal: (json['todays_deal'] as num?)?.toInt(),
  featured: (json['featured'] as num?)?.toInt(),
  currentStock: (json['current_stock'] as num?)?.toInt(),
  unit: json['unit'] as String?,
  price: (json['price'] as num?)?.toInt(),
  discount: (json['discount'] as num?)?.toInt(),
  discountType: json['discount_type'] as String?,
  tax: (json['tax'] as num?)?.toInt(),
  taxType: json['tax_type'],
  shippingType: json['shipping_type'] as String?,
  shippingCost: (json['shipping_cost'] as num?)?.toInt(),
  numberOfSales: (json['number_of_sales'] as num?)?.toInt(),
  rating: (json['rating'] as num?)?.toInt(),
  description: json['description'] as String?,
  stocks: (json['stocks'] as List<dynamic>?)
      ?.map((e) => ProductDetailesStock.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductDetailesDatumToJson(
  ProductDetailesDatum instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'added_by': instance.addedBy,
  'category': instance.category,
  'brand': instance.brand,
  'photos': instance.photos,
  'thumbnail_image': instance.thumbnailImage,
  'tags': instance.tags,
  'colors': instance.colors,
  'todays_deal': instance.todaysDeal,
  'featured': instance.featured,
  'current_stock': instance.currentStock,
  'unit': instance.unit,
  'price': instance.price,
  'discount': instance.discount,
  'discount_type': instance.discountType,
  'tax': instance.tax,
  'tax_type': instance.taxType,
  'shipping_type': instance.shippingType,
  'shipping_cost': instance.shippingCost,
  'number_of_sales': instance.numberOfSales,
  'rating': instance.rating,
  'description': instance.description,
  'stocks': instance.stocks,
};
