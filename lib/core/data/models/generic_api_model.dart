import 'package:json_annotation/json_annotation.dart';

part 'generic_api_model.g.dart';

@JsonSerializable()
class GenericApiResponseModel extends Object {
  @JsonKey(name: 'response_code')
  int? responseCode;

  @JsonKey(name: 'response_message')
  String? responseMessage;

  @JsonKey(name: 'success')
  bool? success;

  @JsonKey(name: 'error_code')
  String? errorCode;

  @JsonKey()
  dynamic data;

  @JsonKey(name: 'error_message')
  String? errorMessage;
  @JsonKey(name: 'message')
  String? message;

  GenericApiResponseModel(
    this.responseCode,
    this.responseMessage,
    this.success,
    this.errorCode,
    this.errorMessage,
    this.data,
    this.message,
  );

  factory GenericApiResponseModel.fromJson(Map<String, dynamic> srcJson) =>
      _$GenericApiResponseModelFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GenericApiResponseModelToJson(this);
}
