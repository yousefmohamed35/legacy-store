import 'package:json_annotation/json_annotation.dart';

import 'product_datum.dart';
import 'product_links.dart';
import 'product_meta.dart';
part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  @JsonKey(name: 'data')
  List<ProductDatum>? data;
  @JsonKey(name: 'links')
  ProductLinks? links;
  @JsonKey(name: 'meta')
  ProductMeta? meta;
  @JsonKey(name: 'success')
  bool? success;
  @JsonKey(name: 'status')
  int? status;

  ProductModel({this.data, this.links, this.meta, this.success, this.status});

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  ProductModel copyWith({
    List<ProductDatum>? data,
    ProductLinks? links,
    ProductMeta? meta,
    bool? success,
    int? status,
  }) {
    return ProductModel(
      data: data ?? this.data,
      links: links ?? this.links,
      meta: meta ?? this.meta,
      success: success ?? this.success,
      status: status ?? this.status,
    );
  }
}
