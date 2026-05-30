import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    required String name,
    required String email,
    @JsonKey(name: 'is_premium') required bool isPremium,
    @JsonKey(name: 'streak_days') required int streakDays,
    @JsonKey(name: 'registered_as_author') required bool registeredAsAuthor,
    @JsonKey(name: 'balance_usd') required double balanceUsd,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}
