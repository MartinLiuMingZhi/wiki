import 'package:json_annotation/json_annotation.dart';

part 'document.g.dart';

@JsonSerializable()
class Document {
  final String id;
  final String title;
  final String content;
  final String? categoryId;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  final bool isFavorite;
  final int wordCount;

  const Document({
    required this.id,
    required this.title,
    required this.content,
    this.categoryId,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
    this.version = 1,
    this.isFavorite = false,
    this.wordCount = 0,
  });

  factory Document.fromJson(Map<String, dynamic> json) => _$DocumentFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentToJson(this);

  Document copyWith({
    String? id,
    String? title,
    String? content,
    String? categoryId,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? version,
    bool? isFavorite,
    int? wordCount,
  }) {
    return Document(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      isFavorite: isFavorite ?? this.isFavorite,
      wordCount: wordCount ?? this.wordCount,
    );
  }
}
