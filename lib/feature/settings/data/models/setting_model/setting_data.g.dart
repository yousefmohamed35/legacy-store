// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingData _$SettingDataFromJson(Map<String, dynamic> json) => SettingData(
  settings: json['settings'] == null
      ? null
      : Settings.fromJson(json['settings'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SettingDataToJson(SettingData instance) =>
    <String, dynamic>{'settings': instance.settings};
