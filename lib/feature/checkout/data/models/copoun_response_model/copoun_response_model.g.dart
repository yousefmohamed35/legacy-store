// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'copoun_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CopounResponseModel _$CopounResponseModelFromJson(Map<String, dynamic> json) =>
    CopounResponseModel(
      responseMessage: json['response_message'] == null
          ? null
          : ResponseMessage.fromJson(
              json['response_message'] as Map<String, dynamic>,
            ),
      cart: (json['cart'] as List<dynamic>?)
          ?.map((e) => Cart.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CopounResponseModelToJson(
  CopounResponseModel instance,
) => <String, dynamic>{
  'response_message': instance.responseMessage,
  'cart': instance.cart,
};
