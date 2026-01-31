import 'package:json_annotation/json_annotation.dart';

import 'checkout_response_order.dart';
part 'checkout_response_data.g.dart';

@JsonSerializable()
class CheckoutResponseData {
  @JsonKey(name: 'order_id')
  int? orderId;
  @JsonKey(name: 'user_id')
  int? userId;
  @JsonKey(name: 'grand_total')
  int? grandTotal;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  @JsonKey(name: 'orders')
  List<CheckoutResponseOrder>? orders;

  CheckoutResponseData({
    this.orderId,
    this.userId,
    this.grandTotal,
    this.createdAt,
    this.orders,
  });

  factory CheckoutResponseData.fromJson(Map<String, dynamic> json) =>
      _$CheckoutResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$CheckoutResponseDataToJson(this);

  CheckoutResponseData copyWith({
    int? orderId,
    int? userId,
    int? grandTotal,
    DateTime? createdAt,
    List<CheckoutResponseOrder>? orders,
  }) {
    return CheckoutResponseData(
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      grandTotal: grandTotal ?? this.grandTotal,
      createdAt: createdAt ?? this.createdAt,
      orders: orders ?? this.orders,
    );
  }
}
