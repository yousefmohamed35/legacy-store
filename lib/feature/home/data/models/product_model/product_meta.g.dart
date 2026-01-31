// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductMeta _$ProductMetaFromJson(Map<String, dynamic> json) => ProductMeta(
  currentPage: json['current_page'] as List<dynamic>?,
  from: json['from'] as List<dynamic>?,
  lastPage: json['last_page'] as List<dynamic>?,
  path: json['path'] as List<dynamic>?,
  perPage: json['per_page'] as List<dynamic>?,
  to: json['to'] as List<dynamic>?,
  total: json['total'] as List<dynamic>?,
  links: (json['links'] as List<dynamic>?)
      ?.map((e) => ProductLink.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductMetaToJson(ProductMeta instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'from': instance.from,
      'last_page': instance.lastPage,
      'path': instance.path,
      'per_page': instance.perPage,
      'to': instance.to,
      'total': instance.total,
      'links': instance.links,
    };
