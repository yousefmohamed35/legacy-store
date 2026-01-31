import 'package:json_annotation/json_annotation.dart';

import 'setting_data.dart';
part 'setting_model.g.dart';

@JsonSerializable()
class SettingModel {
  @JsonKey(name: 'data')
  SettingData? data;
  @JsonKey(name: 'success')
  bool? success;
  @JsonKey(name: 'status')
  int? status;

  SettingModel({this.data, this.success, this.status});

  factory SettingModel.fromJson(Map<String, dynamic> json) =>
      _$SettingModelFromJson(json);

  Map<String, dynamic> toJson() => _$SettingModelToJson(this);

  SettingModel copyWith({SettingData? data, bool? success, int? status}) {
    return SettingModel(
      data: data ?? this.data,
      success: success ?? this.success,
      status: status ?? this.status,
    );
  }
}
