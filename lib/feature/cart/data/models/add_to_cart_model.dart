import 'package:json_annotation/json_annotation.dart';

part 'add_to_cart_model.g.dart';

@JsonSerializable()
class AddToCartModel {
  @JsonKey(name: 'id')
  String? id;
  @JsonKey(name: 'temp_user_id')
  String? tempUserId;
  @JsonKey(name: 'quantity')
  int? quantity;
  @JsonKey(name: 'variant')
  String? variant;

  AddToCartModel({this.id, this.tempUserId, this.quantity, this.variant});

  factory AddToCartModel.fromJson(Map<String, dynamic> json) {
    return _$AddToCartModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AddToCartModelToJson(this);

  AddToCartModel copyWith({
    String? id,
    String? tempUserId,
    int? quantity,
    String? variant,
  }) {
    return AddToCartModel(
      id: id ?? this.id,
      tempUserId: tempUserId ?? this.tempUserId,
      quantity: quantity ?? this.quantity,
      variant: variant ?? this.variant,
    );
  }
}
