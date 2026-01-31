// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detailes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDetailesModel _$ProductDetailesModelFromJson(
  Map<String, dynamic> json,
) => ProductDetailesModel(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => ProductDetailesDatum.fromJson(e as Map<String, dynamic>))
      .toList(),
  success: json['success'] as bool?,
  status: (json['status'] as num?)?.toInt(),
);

Map<String, dynamic> _$ProductDetailesModelToJson(
  ProductDetailesModel instance,
) => <String, dynamic>{
  'data': instance.data,
  'success': instance.success,
  'status': instance.status,
};
