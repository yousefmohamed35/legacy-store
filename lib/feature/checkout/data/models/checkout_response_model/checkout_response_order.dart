import 'package:json_annotation/json_annotation.dart';

import 'checkout_response_item.dart';
import 'checkout_response_shipping_address.dart';
part 'checkout_response_order.g.dart';

@JsonSerializable()
class CheckoutResponseOrder {
  @JsonKey(name: 'order_code')
  String? orderCode;
  @JsonKey(name: 'order_total')
  int? orderTotal;
  @JsonKey(name: 'payment_type')
  String? paymentType;
  @JsonKey(name: 'delivery_status')
  String? deliveryStatus;
  @JsonKey(name: 'shipping_address')
  CheckoutResponseShippingAddress? shippingAddress;
  @JsonKey(name: 'items')
  List<CheckoutResponseItem>? items;

  CheckoutResponseOrder({
    this.orderCode,
    this.orderTotal,
    this.paymentType,
    this.deliveryStatus,
    this.shippingAddress,
    this.items,
  });

  factory CheckoutResponseOrder.fromJson(Map<String, dynamic> json) =>
      _$CheckoutResponseOrderFromJson(json);

  Map<String, dynamic> toJson() => _$CheckoutResponseOrderToJson(this);

  CheckoutResponseOrder copyWith({
    String? orderCode,
    int? orderTotal,
    String? paymentType,
    String? deliveryStatus,
    CheckoutResponseShippingAddress? shippingAddress,
    List<CheckoutResponseItem>? items,
  }) {
    return CheckoutResponseOrder(
      orderCode: orderCode ?? this.orderCode,
      orderTotal: orderTotal ?? this.orderTotal,
      paymentType: paymentType ?? this.paymentType,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      items: items ?? this.items,
    );
  }
}
