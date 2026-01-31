// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'copoun_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CopounRequest _$CopounRequestFromJson(Map<String, dynamic> json) =>
    CopounRequest(
      tempUserId: json['temp_user_id'] as String?,
      code: json['code'] as String?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$CopounRequestToJson(CopounRequest instance) =>
    <String, dynamic>{
      'temp_user_id': instance.tempUserId,
      'code': instance.code,
      'email': instance.email,
    };
