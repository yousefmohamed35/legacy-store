// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sliders.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Sliders _$SlidersFromJson(Map<String, dynamic> json) => Sliders(
  result: json['result'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => SlidersDatum.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SlidersToJson(Sliders instance) => <String, dynamic>{
  'result': instance.result,
  'message': instance.message,
  'data': instance.data,
};
