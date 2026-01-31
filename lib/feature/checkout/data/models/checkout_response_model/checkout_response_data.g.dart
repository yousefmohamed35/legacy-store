// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_response_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutResponseData _$CheckoutResponseDataFromJson(
  Map<String, dynamic> json,
) => CheckoutResponseData(
  orderId: (json['order_id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  grandTotal: (json['grand_total'] as num?)?.toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  orders: (json['orders'] as List<dynamic>?)
      ?.map((e) => CheckoutResponseOrder.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CheckoutResponseDataToJson(
  CheckoutResponseData instance,
) => <String, dynamic>{
  'order_id': instance.orderId,
  'user_id': instance.userId,
  'grand_total': instance.grandTotal,
  'created_at': instance.createdAt?.toIso8601String(),
  'orders': instance.orders,
};
