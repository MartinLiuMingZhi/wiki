// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Bookmark _$BookmarkFromJson(Map<String, dynamic> json) => Bookmark(
      id: json['id'] as String,
      ebookId: json['ebookId'] as String,
      pageNumber: json['pageNumber'] as int,
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$BookmarkToJson(Bookmark instance) => <String, dynamic>{
      'id': instance.id,
      'ebookId': instance.ebookId,
      'pageNumber': instance.pageNumber,
      'note': instance.note,
      'createdAt': instance.createdAt.toIso8601String(),
    };
