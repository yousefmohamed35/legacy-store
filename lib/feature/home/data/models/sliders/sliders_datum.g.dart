// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sliders_datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SlidersDatum _$SlidersDatumFromJson(Map<String, dynamic> json) => SlidersDatum(
  id: (json['id'] as num?)?.toInt(),
  photo: json['photo'] as String?,
  published: (json['published'] as num?)?.toInt(),
  link: json['link'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  photoFile: json['photo_file'] == null
      ? null
      : PhotoFile.fromJson(json['photo_file'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SlidersDatumToJson(SlidersDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'photo': instance.photo,
      'published': instance.published,
      'link': instance.link,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'photo_file': instance.photoFile,
    };
