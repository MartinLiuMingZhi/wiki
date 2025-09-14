import 'package:json_annotation/json_annotation.dart';
import 'bookmark.dart';

part 'ebook.g.dart';

@JsonSerializable()
class Ebook {
  final String id;
  final String title;
  final String author;
  final String localFilePath;
  final String? remoteFileUrl;
  final String? coverImagePath;
  final String? categoryId;
  final List<String> tags;
  final String? description;
  final int fileSize;
  final int pageCount;
  final int currentPage;
  final double progress;
  final DateTime uploadDate;
  final DateTime lastReadDate;
  final bool isFavorite;
  final List<Bookmark> bookmarks;

  const Ebook({
    required this.id,
    required this.title,
    required this.author,
    required this.localFilePath,
    this.remoteFileUrl,
    this.coverImagePath,
    this.categoryId,
    this.tags = const [],
    this.description,
    this.fileSize = 0,
    this.pageCount = 0,
    this.currentPage = 0,
    this.progress = 0.0,
    required this.uploadDate,
    required this.lastReadDate,
    this.isFavorite = false,
    this.bookmarks = const [],
  });

  factory Ebook.fromJson(Map<String, dynamic> json) => _$EbookFromJson(json);
  Map<String, dynamic> toJson() => _$EbookToJson(this);

  Ebook copyWith({
    String? id,
    String? title,
    String? author,
    String? localFilePath,
    String? remoteFileUrl,
    String? coverImagePath,
    String? categoryId,
    List<String>? tags,
    String? description,
    int? fileSize,
    int? pageCount,
    int? currentPage,
    double? progress,
    DateTime? uploadDate,
    DateTime? lastReadDate,
    bool? isFavorite,
    List<Bookmark>? bookmarks,
  }) {
    return Ebook(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      localFilePath: localFilePath ?? this.localFilePath,
      remoteFileUrl: remoteFileUrl ?? this.remoteFileUrl,
      coverImagePath: coverImagePath ?? this.coverImagePath,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      description: description ?? this.description,
      fileSize: fileSize ?? this.fileSize,
      pageCount: pageCount ?? this.pageCount,
      currentPage: currentPage ?? this.currentPage,
      progress: progress ?? this.progress,
      uploadDate: uploadDate ?? this.uploadDate,
      lastReadDate: lastReadDate ?? this.lastReadDate,
      isFavorite: isFavorite ?? this.isFavorite,
      bookmarks: bookmarks ?? this.bookmarks,
    );
  }
}
