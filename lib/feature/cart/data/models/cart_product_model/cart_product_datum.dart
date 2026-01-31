import 'package:json_annotation/json_annotation.dart';

import 'cart_product.dart';
part 'cart_product_datum.g.dart';

@JsonSerializable()
class CartProductDatum {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'owner_id')
  int? ownerId;
  @JsonKey(name: 'user_id')
  dynamic userId;
  @JsonKey(name: 'temp_user_id')
  String? tempUserId;
  @JsonKey(name: 'address_id')
  int? addressId;
  @JsonKey(name: 'product_id')
  int? productId;
  @JsonKey(name: 'variation')
  String? variation;
  @JsonKey(name: 'price')
  int? price;
  @JsonKey(name: 'tax')
  int? tax;
  @JsonKey(name: 'shipping_cost')
  int? shippingCost;
  @JsonKey(name: 'shipping_type')
  String? shippingType;
  @JsonKey(name: 'pickup_point')
  dynamic pickupPoint;
  @JsonKey(name: 'discount')
  int? discount;
  @JsonKey(name: 'product_referral_code')
  dynamic productReferralCode;
  @JsonKey(name: 'coupon_code')
  dynamic couponCode;
  @JsonKey(name: 'coupon_applied')
  int? couponApplied;
  @JsonKey(name: 'quantity')
  int? quantity;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  DateTime? updatedAt;
  @JsonKey(name: 'product')
  CartProduct? product;

  CartProductDatum({
    this.id,
    this.ownerId,
    this.userId,
    this.tempUserId,
    this.addressId,
    this.productId,
    this.variation,
    this.price,
    this.tax,
    this.shippingCost,
    this.shippingType,
    this.pickupPoint,
    this.discount,
    this.productReferralCode,
    this.couponCode,
    this.couponApplied,
    this.quantity,
    this.createdAt,
    this.updatedAt,
    this.product,
  });

  factory CartProductDatum.fromJson(Map<String, dynamic> json) =>
      _$CartProductDatumFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductDatumToJson(this);

  CartProductDatum copyWith({
    int? id,
    int? ownerId,
    dynamic userId,
    String? tempUserId,
    int? addressId,
    int? productId,
    String? variation,
    int? price,
    int? tax,
    int? shippingCost,
    String? shippingType,
    dynamic pickupPoint,
    int? discount,
    dynamic productReferralCode,
    dynamic couponCode,
    int? couponApplied,
    int? quantity,
    DateTime? createdAt,
    DateTime? updatedAt,
    CartProduct? product,
  }) {
    return CartProductDatum(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      userId: userId ?? this.userId,
      tempUserId: tempUserId ?? this.tempUserId,
      addressId: addressId ?? this.addressId,
      productId: productId ?? this.productId,
      variation: variation ?? this.variation,
      price: price ?? this.price,
      tax: tax ?? this.tax,
      shippingCost: shippingCost ?? this.shippingCost,
      shippingType: shippingType ?? this.shippingType,
      pickupPoint: pickupPoint ?? this.pickupPoint,
      discount: discount ?? this.discount,
      productReferralCode: productReferralCode ?? this.productReferralCode,
      couponCode: couponCode ?? this.couponCode,
      couponApplied: couponApplied ?? this.couponApplied,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      product: product ?? this.product,
    );
  }
}
