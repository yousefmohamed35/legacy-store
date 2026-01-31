// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_response_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutResponseItem _$CheckoutResponseItemFromJson(
  Map<String, dynamic> json,
) => CheckoutResponseItem(
  productId: (json['product_id'] as num?)?.toInt(),
  productName: json['product_name'] as String?,
  variation: json['variation'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
  price: (json['price'] as num?)?.toInt(),
  tax: (json['tax'] as num?)?.toInt(),
  shippingCost: (json['shipping_cost'] as num?)?.toInt(),
);

Map<String, dynamic> _$CheckoutResponseItemToJson(
  CheckoutResponseItem instance,
) => <String, dynamic>{
  'product_id': instance.productId,
  'product_name': instance.productName,
  'variation': instance.variation,
  'quantity': instance.quantity,
  'price': instance.price,
  'tax': instance.tax,
  'shipping_cost': instance.shippingCost,
};
