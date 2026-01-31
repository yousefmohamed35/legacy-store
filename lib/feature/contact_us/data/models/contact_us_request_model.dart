import 'package:json_annotation/json_annotation.dart';

part 'contact_us_request_model.g.dart';

@JsonSerializable()
class ContactUsRequestModel {
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'email')
  String? email;
  @JsonKey(name: 'message')
  String? message;
  @JsonKey(name: 'extra_key')
  String? extraKey;

  ContactUsRequestModel({this.name, this.email, this.message, this.extraKey});

  factory ContactUsRequestModel.fromJson(Map<String, dynamic> json) {
    return _$ContactUsRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ContactUsRequestModelToJson(this);

  ContactUsRequestModel copyWith({
    String? name,
    String? email,
    String? message,
    String? extraKey,
  }) {
    return ContactUsRequestModel(
      name: name ?? this.name,
      email: email ?? this.email,
      message: message ?? this.message,
      extraKey: extraKey ?? this.extraKey,
    );
  }
}
