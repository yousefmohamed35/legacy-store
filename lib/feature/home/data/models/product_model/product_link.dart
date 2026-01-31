import 'package:json_annotation/json_annotation.dart';

part 'product_link.g.dart';

@JsonSerializable()
class ProductLink {
  @JsonKey(name: 'url')
  dynamic url;
  @JsonKey(name: 'label')
  String? label;
  @JsonKey(name: 'active')
  bool? active;

  ProductLink({this.url, this.label, this.active});

  factory ProductLink.fromJson(Map<String, dynamic> json) =>
      _$ProductLinkFromJson(json);

  Map<String, dynamic> toJson() => _$ProductLinkToJson(this);

  ProductLink copyWith({dynamic url, String? label, bool? active}) {
    return ProductLink(
      url: url ?? this.url,
      label: label ?? this.label,
      active: active ?? this.active,
    );
  }
}
