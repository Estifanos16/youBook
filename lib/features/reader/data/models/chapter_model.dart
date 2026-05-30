import 'package:freezed_annotation/freezed_annotation.dart';

part 'chapter_model.freezed.dart';
part 'chapter_model.g.dart';

@freezed
class ChapterModel with _$ChapterModel {
  const factory ChapterModel({
    required int id,
    @JsonKey(name: 'book_id') required int bookId,
    required String title,
    required String content,
    required int timestamp,
  }) = _ChapterModel;

  factory ChapterModel.fromJson(Map<String, dynamic> json) => _$ChapterModelFromJson(json);
}
