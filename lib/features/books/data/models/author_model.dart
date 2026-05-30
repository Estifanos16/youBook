import 'package:freezed_annotation/freezed_annotation.dart';

part 'author_model.freezed.dart';
part 'author_model.g.dart';

@freezed
class AuthorModel with _$AuthorModel {
  const factory AuthorModel({
    required int id,
    @JsonKey(name: 'user_id') int? userId,
    required String name,
    required String bio,
    @JsonKey(name: 'subscribers_count') required int subscribersCount,
    @JsonKey(name: 'views_count') required int viewsCount,
    @JsonKey(name: 'earnings_usd') required double earningsUsd,
    @JsonKey(name: 'avatar_color_hex') required String avatarColorHex,
  }) = _AuthorModel;

  factory AuthorModel.fromJson(Map<String, dynamic> json) => _$AuthorModelFromJson(json);
}
