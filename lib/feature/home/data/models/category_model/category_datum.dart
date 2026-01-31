import 'package:json_annotation/json_annotation.dart';

import 'category_links.dart';
part 'category_datum.g.dart';

@JsonSerializable()
class CategoryDatum {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'banner')
  String? banner;
  @JsonKey(name: 'icon')
  String? icon;
  @JsonKey(name: 'number_of_children')
  int? numberOfChildren;
  @JsonKey(name: 'links')
  CategoryLinks? links;

  CategoryDatum({
    this.id,
    this.name,
    this.banner,
    this.icon,
    this.numberOfChildren,
    this.links,
  });

  factory CategoryDatum.fromJson(Map<String, dynamic> json) =>
      _$CategoryDatumFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDatumToJson(this);
  CategoryDatum copyWith({
    int? id,
    String? name,
    String? banner,
    String? icon,
    int? numberOfChildren,
    CategoryLinks? links,
  }) {
    return CategoryDatum(
      id: id ?? this.id,
      name: name ?? this.name,
      banner: banner ?? this.banner,
      icon: icon ?? this.icon,
      numberOfChildren: numberOfChildren ?? this.numberOfChildren,
      links: links ?? this.links,
    );
  }
}
