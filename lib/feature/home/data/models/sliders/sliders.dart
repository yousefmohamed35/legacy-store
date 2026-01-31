import 'package:json_annotation/json_annotation.dart';

import 'sliders_datum.dart';
part 'sliders.g.dart';

@JsonSerializable()
class Sliders {
  @JsonKey(name: 'result')
  bool? result;
  @JsonKey(name: 'message')
  String? message;
  @JsonKey(name: 'data')
  List<SlidersDatum>? data;

  Sliders({this.result, this.message, this.data});

  factory Sliders.fromJson(Map<String, dynamic> json) =>
      _$SlidersFromJson(json);
  Map<String, dynamic> toJson() => _$SlidersToJson(this);
  Sliders copyWith({bool? result, String? message, List<SlidersDatum>? data}) {
    return Sliders(
      result: result ?? this.result,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}
