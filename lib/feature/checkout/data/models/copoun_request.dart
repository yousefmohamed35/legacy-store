import 'package:json_annotation/json_annotation.dart';

part 'copoun_request.g.dart';

@JsonSerializable()
class CopounRequest {
  @JsonKey(name: 'temp_user_id')
  String? tempUserId;
  @JsonKey(name: 'code')
  String? code;
  @JsonKey(name: 'email')
  String? email;

  CopounRequest({this.tempUserId, this.code, this.email});

  factory CopounRequest.fromJson(Map<String, dynamic> json) =>
      _$CopounRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CopounRequestToJson(this);

  CopounRequest copyWith({String? tempUserId, String? code, String? email}) {
    return CopounRequest(
      tempUserId: tempUserId ?? this.tempUserId,
      code: code ?? this.code,
      email: email ?? this.email,
    );
  }
}
