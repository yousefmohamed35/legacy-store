import 'package:json_annotation/json_annotation.dart';

part 'response_message.g.dart';
@JsonSerializable()
class ResponseMessage {
  @JsonKey(name: 'message')
  String? message;

  ResponseMessage({this.message});

  factory ResponseMessage.fromJson(Map<String, dynamic> json) {
    return _$ResponseMessageFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ResponseMessageToJson(this);

  ResponseMessage copyWith({String? message}) {
    return ResponseMessage(message: message ?? this.message);
  }
}
