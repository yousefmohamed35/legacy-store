// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_to_cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddToCartModel _$AddToCartModelFromJson(Map<String, dynamic> json) =>
    AddToCartModel(
      id: json['id'] as String?,
      tempUserId: json['temp_user_id'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      variant: json['variant'] as String?,
    );

Map<String, dynamic> _$AddToCartModelToJson(AddToCartModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'temp_user_id': instance.tempUserId,
      'quantity': instance.quantity,
      'variant': instance.variant,
    };
