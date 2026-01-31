// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product_datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartProductDatum _$CartProductDatumFromJson(Map<String, dynamic> json) =>
    CartProductDatum(
      id: (json['id'] as num?)?.toInt(),
      ownerId: (json['owner_id'] as num?)?.toInt(),
      userId: json['user_id'],
      tempUserId: json['temp_user_id'] as String?,
      addressId: (json['address_id'] as num?)?.toInt(),
      productId: (json['product_id'] as num?)?.toInt(),
      variation: json['variation'] as String?,
      price: (json['price'] as num?)?.toInt(),
      tax: (json['tax'] as num?)?.toInt(),
      shippingCost: (json['shipping_cost'] as num?)?.toInt(),
      shippingType: json['shipping_type'] as String?,
      pickupPoint: json['pickup_point'],
      discount: (json['discount'] as num?)?.toInt(),
      productReferralCode: json['product_referral_code'],
      couponCode: json['coupon_code'],
      couponApplied: (json['coupon_applied'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      product: json['product'] == null
          ? null
          : CartProduct.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CartProductDatumToJson(CartProductDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'owner_id': instance.ownerId,
      'user_id': instance.userId,
      'temp_user_id': instance.tempUserId,
      'address_id': instance.addressId,
      'product_id': instance.productId,
      'variation': instance.variation,
      'price': instance.price,
      'tax': instance.tax,
      'shipping_cost': instance.shippingCost,
      'shipping_type': instance.shippingType,
      'pickup_point': instance.pickupPoint,
      'discount': instance.discount,
      'product_referral_code': instance.productReferralCode,
      'coupon_code': instance.couponCode,
      'coupon_applied': instance.couponApplied,
      'quantity': instance.quantity,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'product': instance.product,
    };
