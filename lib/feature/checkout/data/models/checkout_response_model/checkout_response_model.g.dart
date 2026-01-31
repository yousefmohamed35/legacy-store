// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutResponseModel _$CheckoutResponseModelFromJson(
  Map<String, dynamic> json,
) => CheckoutResponseModel(
  success: json['success'] as bool?,
  status: (json['status'] as num?)?.toInt(),
  data: json['data'] == null
      ? null
      : CheckoutResponseData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CheckoutResponseModelToJson(
  CheckoutResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'status': instance.status,
  'data': instance.data,
};
