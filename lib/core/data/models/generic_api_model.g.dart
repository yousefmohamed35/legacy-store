// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenericApiResponseModel _$GenericApiResponseModelFromJson(
  Map<String, dynamic> json,
) => GenericApiResponseModel(
  (json['response_code'] as num?)?.toInt(),
  json['response_message'] as String?,
  json['success'] as bool?,
  json['error_code'] as String?,
  json['error_message'] as String?,
  json['data'],
  json['message'] as String?,
);

Map<String, dynamic> _$GenericApiResponseModelToJson(
  GenericApiResponseModel instance,
) => <String, dynamic>{
  'response_code': instance.responseCode,
  'response_message': instance.responseMessage,
  'success': instance.success,
  'error_code': instance.errorCode,
  'data': instance.data,
  'error_message': instance.errorMessage,
  'message': instance.message,
};
