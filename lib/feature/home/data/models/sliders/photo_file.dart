import 'package:freezed_annotation/freezed_annotation.dart';

part 'photo_file.g.dart';

@JsonSerializable()
class PhotoFile {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'file_original_name')
  String? fileOriginalName;
  @JsonKey(name: 'file_name')
  String? fileName;
  @JsonKey(name: 'user_id')
  int? userId;
  @JsonKey(name: 'file_size')
  int? fileSize;
  @JsonKey(name: 'extension')
  String? extension;
  @JsonKey(name: 'type')
  String? type;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  DateTime? updatedAt;
  @JsonKey(name: 'deleted_at')
  dynamic deletedAt;

  PhotoFile({
    this.id,
    this.fileOriginalName,
    this.fileName,
    this.userId,
    this.fileSize,
    this.extension,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory PhotoFile.fromJson(Map<String, dynamic> json) =>
      _$PhotoFileFromJson(json);

  Map<String, dynamic> toJson() => _$PhotoFileToJson(this);

  PhotoFile copyWith({
    int? id,
    String? fileOriginalName,
    String? fileName,
    int? userId,
    int? fileSize,
    String? extension,
    String? type,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) {
    return PhotoFile(
      id: id ?? this.id,
      fileOriginalName: fileOriginalName ?? this.fileOriginalName,
      fileName: fileName ?? this.fileName,
      userId: userId ?? this.userId,
      fileSize: fileSize ?? this.fileSize,
      extension: extension ?? this.extension,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}
