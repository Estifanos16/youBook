import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_model.freezed.dart';
part 'book_model.g.dart';

@freezed
class BookModel with _$BookModel {
  const factory BookModel({
    required int id,
    required String title,
    @JsonKey(name: 'author_id') required int authorId,
    @JsonKey(name: 'author_name') required String authorName,
    required String description,
    required String genre,
    @JsonKey(name: 'views_count') required int viewsCount,
    @JsonKey(name: 'likes_count') required int likesCount,
    @JsonKey(name: 'cover_color_hex') required String coverColorHex,
    @JsonKey(name: 'is_premium_only') required bool isPremiumOnly,
    required double rating,
    required int timestamp,
    @JsonKey(name: 's3_pdf_key') String? s3PdfKey,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) => _$BookModelFromJson(json);
}
