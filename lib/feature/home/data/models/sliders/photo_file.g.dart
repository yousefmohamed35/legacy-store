// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoFile _$PhotoFileFromJson(Map<String, dynamic> json) => PhotoFile(
  id: (json['id'] as num?)?.toInt(),
  fileOriginalName: json['file_original_name'] as String?,
  fileName: json['file_name'] as String?,
  userId: (json['user_id'] as num?)?.toInt(),
  fileSize: (json['file_size'] as num?)?.toInt(),
  extension: json['extension'] as String?,
  type: json['type'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  deletedAt: json['deleted_at'],
);

Map<String, dynamic> _$PhotoFileToJson(PhotoFile instance) => <String, dynamic>{
  'id': instance.id,
  'file_original_name': instance.fileOriginalName,
  'file_name': instance.fileName,
  'user_id': instance.userId,
  'file_size': instance.fileSize,
  'extension': instance.extension,
  'type': instance.type,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'deleted_at': instance.deletedAt,
};
