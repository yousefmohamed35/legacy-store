import 'package:freezed_annotation/freezed_annotation.dart';
part 'generic_dropdown_list_model.g.dart';

@JsonSerializable()
class GenericDropdownListModel {
  @JsonKey(name: "data")
  List<DropdownItemResponseModel>? data;

  GenericDropdownListModel({this.data});

  factory GenericDropdownListModel.fromJson(Map<String, dynamic> json) =>
      _$GenericDropdownListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GenericDropdownListModelToJson(this);
}

@JsonSerializable()
class DropdownItemResponseModel {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "cost")
  int? cost;

  DropdownItemResponseModel({this.id, this.name, this.cost});

  factory DropdownItemResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DropdownItemResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$DropdownItemResponseModelToJson(this);
}
