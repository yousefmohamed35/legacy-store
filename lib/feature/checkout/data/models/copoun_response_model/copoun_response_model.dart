import 'package:json_annotation/json_annotation.dart';

import 'cart.dart';
import 'response_message.dart';
part 'copoun_response_model.g.dart';

@JsonSerializable()
class CopounResponseModel {
  @JsonKey(name: 'response_message')
  ResponseMessage? responseMessage;
  @JsonKey(name: 'cart')
  List<Cart>? cart;

  CopounResponseModel({this.responseMessage, this.cart});

  factory CopounResponseModel.fromJson(Map<String, dynamic> json) {
    return _$CopounResponseModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CopounResponseModelToJson(this);
  CopounResponseModel copyWith({
    ResponseMessage? responseMessage,
    List<Cart>? cart,
  }) {
    return CopounResponseModel(
      responseMessage: responseMessage ?? this.responseMessage,
      cart: cart ?? this.cart,
    );
  }
}
