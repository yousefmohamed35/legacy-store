import 'package:json_annotation/json_annotation.dart';

part 'product_links.g.dart';

@JsonSerializable()
class ProductLinks {
  @JsonKey(name: 'first')
  List<dynamic>? first;
  @JsonKey(name: 'last')
  List<dynamic>? last;
  @JsonKey(name: 'prev')
  List<dynamic>? prev;
  @JsonKey(name: 'next')
  List<dynamic>? next;

  ProductLinks({this.first, this.last, this.prev, this.next});

  factory ProductLinks.fromJson(Map<String, dynamic> json) =>
      _$ProductLinksFromJson(json);

  Map<String, dynamic> toJson() => _$ProductLinksToJson(this);

  ProductLinks copyWith({
    List<dynamic>? first,
    List<dynamic>? last,
    List<dynamic>? prev,
    List<String>? next,
  }) {
    return ProductLinks(
      first: first ?? this.first,
      last: last ?? this.last,
      prev: prev ?? this.prev,
      next: next ?? this.next,
    );
  }
}
