// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_response_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutResponseOrder _$CheckoutResponseOrderFromJson(
  Map<String, dynamic> json,
) => CheckoutResponseOrder(
  orderCode: json['order_code'] as String?,
  orderTotal: (json['order_total'] as num?)?.toInt(),
  paymentType: json['payment_type'] as String?,
  deliveryStatus: json['delivery_status'] as String?,
  shippingAddress: json['shipping_address'] == null
      ? null
      : CheckoutResponseShippingAddress.fromJson(
          json['shipping_address'] as Map<String, dynamic>,
        ),
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => CheckoutResponseItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CheckoutResponseOrderToJson(
  CheckoutResponseOrder instance,
) => <String, dynamic>{
  'order_code': instance.orderCode,
  'order_total': instance.orderTotal,
  'payment_type': instance.paymentType,
  'delivery_status': instance.deliveryStatus,
  'shipping_address': instance.shippingAddress,
  'items': instance.items,
};
