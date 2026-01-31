import 'package:freezed_annotation/freezed_annotation.dart';

import 'checkout_response_data.dart';
part 'checkout_response_model.g.dart';

@JsonSerializable()
class CheckoutResponseModel {
  @JsonKey(name: 'success')
  bool? success;
  @JsonKey(name: 'status')
  int? status;
  @JsonKey(name: 'data')
  CheckoutResponseData? data;

  CheckoutResponseModel({this.success, this.status, this.data});

  factory CheckoutResponseModel.fromJson(Map<String, dynamic> json) {
    return _$CheckoutResponseModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CheckoutResponseModelToJson(this);
  CheckoutResponseModel copyWith({
    bool? success,
    int? status,
    CheckoutResponseData? data,
  }) {
    return CheckoutResponseModel(
      success: success ?? this.success,
      status: status ?? this.status,
      data: data ?? this.data,
    );
  }
}
