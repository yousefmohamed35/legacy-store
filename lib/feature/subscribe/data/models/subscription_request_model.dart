import 'package:json_annotation/json_annotation.dart';
part 'subscription_request_model.g.dart';

@JsonSerializable()
class SubscriptionRequestModel {
  @JsonKey(name: 'sub_email')
  String? subEmail;
  @JsonKey(name: 'extra_key')
  String? extraKey;

  SubscriptionRequestModel({this.subEmail, this.extraKey});

  factory SubscriptionRequestModel.fromJson(Map<String, dynamic> json) {
    return _$SubscriptionRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SubscriptionRequestModelToJson(this);
}
