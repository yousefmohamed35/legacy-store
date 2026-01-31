import 'package:json_annotation/json_annotation.dart';

import 'product_detailes_datum.dart';
part 'product_detailes_model.g.dart';

@JsonSerializable()
class ProductDetailesModel {
  @JsonKey(name: 'data')
  List<ProductDetailesDatum>? data;
  @JsonKey(name: 'success')
  bool? success;
  @JsonKey(name: 'status')
  int? status;

  ProductDetailesModel({this.data, this.success, this.status});

  factory ProductDetailesModel.fromJson(Map<String, dynamic> json) {
    return _$ProductDetailesModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ProductDetailesModelToJson(this);

  ProductDetailesModel copyWith({
    List<ProductDetailesDatum>? data,
    bool? success,
    int? status,
  }) {
    return ProductDetailesModel(
      data: data ?? this.data,
      success: success ?? this.success,
      status: status ?? this.status,
    );
  }
}
