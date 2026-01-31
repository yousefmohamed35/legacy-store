// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_dropdown_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenericDropdownListModel _$GenericDropdownListModelFromJson(
  Map<String, dynamic> json,
) => GenericDropdownListModel(
  data: (json['data'] as List<dynamic>?)
      ?.map(
        (e) => DropdownItemResponseModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$GenericDropdownListModelToJson(
  GenericDropdownListModel instance,
) => <String, dynamic>{'data': instance.data};

DropdownItemResponseModel _$DropdownItemResponseModelFromJson(
  Map<String, dynamic> json,
) => DropdownItemResponseModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  cost: (json['cost'] as num?)?.toInt(),
);

Map<String, dynamic> _$DropdownItemResponseModelToJson(
  DropdownItemResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'cost': instance.cost,
};
