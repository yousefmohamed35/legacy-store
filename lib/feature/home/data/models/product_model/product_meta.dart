import 'package:json_annotation/json_annotation.dart';

import 'product_link.dart';
part 'product_meta.g.dart';

@JsonSerializable()
class ProductMeta {
  @JsonKey(name: 'current_page')
  List<dynamic>? currentPage;
  @JsonKey(name: 'from')
  List<dynamic>? from;
  @JsonKey(name: 'last_page')
  List<dynamic>? lastPage;
  @JsonKey(name: 'path')
  List<dynamic>? path;
  @JsonKey(name: 'per_page')
  List<dynamic>? perPage;
  @JsonKey(name: 'to')
  List<dynamic>? to;
  @JsonKey(name: 'total')
  List<dynamic>? total;
  @JsonKey(name: 'links')
  List<ProductLink>? links;

  ProductMeta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.path,
    this.perPage,
    this.to,
    this.total,
    this.links,
  });

  factory ProductMeta.fromJson(Map<String, dynamic> json) =>
      _$ProductMetaFromJson(json);

  Map<String, dynamic> toJson() => _$ProductMetaToJson(this);

  ProductMeta copyWith({
    List<dynamic>? currentPage,
    List<dynamic>? from,
    List<dynamic>? lastPage,
    List<dynamic>? path,
    List<dynamic>? perPage,
    List<dynamic>? to,
    List<dynamic>? total,
    List<ProductLink>? links,
  }) {
    return ProductMeta(
      currentPage: currentPage ?? this.currentPage,
      from: from ?? this.from,
      lastPage: lastPage ?? this.lastPage,
      path: path ?? this.path,
      perPage: perPage ?? this.perPage,
      to: to ?? this.to,
      total: total ?? this.total,
      links: links ?? this.links,
    );
  }
}
