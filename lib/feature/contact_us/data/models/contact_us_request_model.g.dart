// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsRequestModel _$ContactUsRequestModelFromJson(
  Map<String, dynamic> json,
) => ContactUsRequestModel(
  name: json['name'] as String?,
  email: json['email'] as String?,
  message: json['message'] as String?,
  extraKey: json['extra_key'] as String?,
);

Map<String, dynamic> _$ContactUsRequestModelToJson(
  ContactUsRequestModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'message': instance.message,
  'extra_key': instance.extraKey,
};
