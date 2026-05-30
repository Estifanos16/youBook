// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      isPremium: json['is_premium'] as bool,
      streakDays: (json['streak_days'] as num).toInt(),
      registeredAsAuthor: json['registered_as_author'] as bool,
      balanceUsd: (json['balance_usd'] as num).toDouble(),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'is_premium': instance.isPremium,
      'streak_days': instance.streakDays,
      'registered_as_author': instance.registeredAsAuthor,
      'balance_usd': instance.balanceUsd,
    };
