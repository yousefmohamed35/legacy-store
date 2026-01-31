import 'package:json_annotation/json_annotation.dart';

import 'category_datum.dart';
part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  @JsonKey(name: 'data')
  List<CategoryDatum>? data;
  @JsonKey(name: 'success')
  bool? success;
  @JsonKey(name: 'status')
  int? status;

  CategoryModel({this.data, this.success, this.status});

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
  CategoryModel copyWith({
    List<CategoryDatum>? data,
    bool? success,
    int? status,
  }) {
    return CategoryModel(
      data: data ?? this.data,
      success: success ?? this.success,
      status: status ?? this.status,
    );
  }
}
