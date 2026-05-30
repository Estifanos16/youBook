// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookModelImpl _$$BookModelImplFromJson(Map<String, dynamic> json) =>
    _$BookModelImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      authorId: (json['author_id'] as num).toInt(),
      authorName: json['author_name'] as String,
      description: json['description'] as String,
      genre: json['genre'] as String,
      viewsCount: (json['views_count'] as num).toInt(),
      likesCount: (json['likes_count'] as num).toInt(),
      coverColorHex: json['cover_color_hex'] as String,
      isPremiumOnly: json['is_premium_only'] as bool,
      rating: (json['rating'] as num).toDouble(),
      timestamp: (json['timestamp'] as num).toInt(),
      s3PdfKey: json['s3_pdf_key'] as String?,
    );

Map<String, dynamic> _$$BookModelImplToJson(_$BookModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'author_id': instance.authorId,
      'author_name': instance.authorName,
      'description': instance.description,
      'genre': instance.genre,
      'views_count': instance.viewsCount,
      'likes_count': instance.likesCount,
      'cover_color_hex': instance.coverColorHex,
      'is_premium_only': instance.isPremiumOnly,
      'rating': instance.rating,
      'timestamp': instance.timestamp,
      's3_pdf_key': instance.s3PdfKey,
    };
