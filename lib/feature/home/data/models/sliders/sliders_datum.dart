import 'package:freezed_annotation/freezed_annotation.dart';

import 'photo_file.dart';
part 'sliders_datum.g.dart';

@JsonSerializable()
class SlidersDatum {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'photo')
  String? photo;
  @JsonKey(name: 'published')
  int? published;
  @JsonKey(name: 'link')
  String? link;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  DateTime? updatedAt;
  @JsonKey(name: 'photo_file')
  PhotoFile? photoFile;

  SlidersDatum({
    this.id,
    this.photo,
    this.published,
    this.link,
    this.createdAt,
    this.updatedAt,
    this.photoFile,
  });

  factory SlidersDatum.fromJson(Map<String, dynamic> json) =>
      _$SlidersDatumFromJson(json);

  Map<String, dynamic> toJson() => _$SlidersDatumToJson(this);

  SlidersDatum copyWith({
    int? id,
    String? photo,
    int? published,
    String? link,
    DateTime? createdAt,
    DateTime? updatedAt,
    PhotoFile? photoFile,
  }) {
    return SlidersDatum(
      id: id ?? this.id,
      photo: photo ?? this.photo,
      published: published ?? this.published,
      link: link ?? this.link,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      photoFile: photoFile ?? this.photoFile,
    );
  }
}
