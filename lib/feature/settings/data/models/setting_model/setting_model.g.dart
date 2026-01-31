// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingModel _$SettingModelFromJson(Map<String, dynamic> json) => SettingModel(
  data: json['data'] == null
      ? null
      : SettingData.fromJson(json['data'] as Map<String, dynamic>),
  success: json['success'] as bool?,
  status: (json['status'] as num?)?.toInt(),
);

Map<String, dynamic> _$SettingModelToJson(SettingModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'status': instance.status,
    };
