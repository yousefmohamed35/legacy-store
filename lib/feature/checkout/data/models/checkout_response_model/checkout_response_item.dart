import 'package:json_annotation/json_annotation.dart';

part 'checkout_response_item.g.dart';

@JsonSerializable()
class CheckoutResponseItem {
  @JsonKey(name: 'product_id')
  int? productId;
  @JsonKey(name: 'product_name')
  String? productName;
  @JsonKey(name: 'variation')
  String? variation;
  @JsonKey(name: 'quantity')
  int? quantity;
  @JsonKey(name: 'price')
  int? price;
  @JsonKey(name: 'tax')
  int? tax;
  @JsonKey(name: 'shipping_cost')
  int? shippingCost;

  CheckoutResponseItem({
    this.productId,
    this.productName,
    this.variation,
    this.quantity,
    this.price,
    this.tax,
    this.shippingCost,
  });

  factory CheckoutResponseItem.fromJson(Map<String, dynamic> json) =>
      _$CheckoutResponseItemFromJson(json);
  Map<String, dynamic> toJson() => _$CheckoutResponseItemToJson(this);

  CheckoutResponseItem copyWith({
    int? productId,
    String? productName,
    String? variation,
    int? quantity,
    int? price,
    int? tax,
    int? shippingCost,
  }) {
    return CheckoutResponseItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      variation: variation ?? this.variation,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      tax: tax ?? this.tax,
      shippingCost: shippingCost ?? this.shippingCost,
    );
  }
}
