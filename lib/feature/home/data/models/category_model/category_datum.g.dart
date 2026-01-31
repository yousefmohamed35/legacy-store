// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryDatum _$CategoryDatumFromJson(Map<String, dynamic> json) =>
    CategoryDatum(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      banner: json['banner'] as String?,
      icon: json['icon'] as String?,
      numberOfChildren: (json['number_of_children'] as num?)?.toInt(),
      links: json['links'] == null
          ? null
          : CategoryLinks.fromJson(json['links'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CategoryDatumToJson(CategoryDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'banner': instance.banner,
      'icon': instance.icon,
      'number_of_children': instance.numberOfChildren,
      'links': instance.links,
    };
