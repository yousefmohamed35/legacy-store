import 'package:json_annotation/json_annotation.dart';

import 'settings.dart';
part 'setting_data.g.dart';

@JsonSerializable()
class SettingData {
  @JsonKey(name: 'settings')
  Settings? settings;

  SettingData({this.settings});

  factory SettingData.fromJson(Map<String, dynamic> json) =>
      _$SettingDataFromJson(json);

  Map<String, dynamic> toJson() => _$SettingDataToJson(this);

  SettingData copyWith({Settings? settings}) {
    return SettingData(settings: settings ?? this.settings);
  }
}
