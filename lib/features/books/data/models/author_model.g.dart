// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthorModelImpl _$$AuthorModelImplFromJson(Map<String, dynamic> json) =>
    _$AuthorModelImpl(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      name: json['name'] as String,
      bio: json['bio'] as String,
      subscribersCount: (json['subscribers_count'] as num).toInt(),
      viewsCount: (json['views_count'] as num).toInt(),
      earningsUsd: (json['earnings_usd'] as num).toDouble(),
      avatarColorHex: json['avatar_color_hex'] as String,
    );

Map<String, dynamic> _$$AuthorModelImplToJson(_$AuthorModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'bio': instance.bio,
      'subscribers_count': instance.subscribersCount,
      'views_count': instance.viewsCount,
      'earnings_usd': instance.earningsUsd,
      'avatar_color_hex': instance.avatarColorHex,
    };
