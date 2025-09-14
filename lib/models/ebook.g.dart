// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ebook.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Ebook _$EbookFromJson(Map<String, dynamic> json) => Ebook(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      localFilePath: json['localFilePath'] as String,
      remoteFileUrl: json['remoteFileUrl'] as String?,
      coverImagePath: json['coverImagePath'] as String?,
      categoryId: json['categoryId'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
      description: json['description'] as String?,
      fileSize: json['fileSize'] as int? ?? 0,
      pageCount: json['pageCount'] as int? ?? 0,
      currentPage: json['currentPage'] as int? ?? 0,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      uploadDate: DateTime.parse(json['uploadDate'] as String),
      lastReadDate: DateTime.parse(json['lastReadDate'] as String),
      isFavorite: json['isFavorite'] as bool? ?? false,
      bookmarks: (json['bookmarks'] as List<dynamic>?)
              ?.map((e) => Bookmark.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$EbookToJson(Ebook instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'author': instance.author,
      'localFilePath': instance.localFilePath,
      'remoteFileUrl': instance.remoteFileUrl,
      'coverImagePath': instance.coverImagePath,
      'categoryId': instance.categoryId,
      'tags': instance.tags,
      'description': instance.description,
      'fileSize': instance.fileSize,
      'pageCount': instance.pageCount,
      'currentPage': instance.currentPage,
      'progress': instance.progress,
      'uploadDate': instance.uploadDate.toIso8601String(),
      'lastReadDate': instance.lastReadDate.toLastReadDate.toIso8601String(),
      'isFavorite': instance.isFavorite,
      'bookmarks': instance.bookmarks,
    };
