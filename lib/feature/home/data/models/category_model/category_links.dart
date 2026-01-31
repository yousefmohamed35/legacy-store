import 'package:json_annotation/json_annotation.dart';

part 'category_links.g.dart';

@JsonSerializable()
class CategoryLinks {
  @JsonKey(name: 'sub_categories')
  List<dynamic>? subCategories;

  CategoryLinks({this.subCategories});

  factory CategoryLinks.fromJson(Map<String, dynamic> json) =>
      _$CategoryLinksFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryLinksToJson(this);

  CategoryLinks copyWith({List<dynamic>? subCategories}) {
    return CategoryLinks(subCategories: subCategories ?? this.subCategories);
  }
}
