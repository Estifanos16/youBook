// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BookModel _$BookModelFromJson(Map<String, dynamic> json) {
  return _BookModel.fromJson(json);
}

/// @nodoc
mixin _$BookModel {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'author_id')
  int get authorId => throw _privateConstructorUsedError;
  @JsonKey(name: 'author_name')
  String get authorName => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get genre => throw _privateConstructorUsedError;
  @JsonKey(name: 'views_count')
  int get viewsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'likes_count')
  int get likesCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'cover_color_hex')
  String get coverColorHex => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_premium_only')
  bool get isPremiumOnly => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  int get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 's3_pdf_key')
  String? get s3PdfKey => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BookModelCopyWith<BookModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookModelCopyWith<$Res> {
  factory $BookModelCopyWith(BookModel value, $Res Function(BookModel) then) =
      _$BookModelCopyWithImpl<$Res, BookModel>;
  @useResult
  $Res call(
      {int id,
      String title,
      @JsonKey(name: 'author_id') int authorId,
      @JsonKey(name: 'author_name') String authorName,
      String description,
      String genre,
      @JsonKey(name: 'views_count') int viewsCount,
      @JsonKey(name: 'likes_count') int likesCount,
      @JsonKey(name: 'cover_color_hex') String coverColorHex,
      @JsonKey(name: 'is_premium_only') bool isPremiumOnly,
      double rating,
      int timestamp,
      @JsonKey(name: 's3_pdf_key') String? s3PdfKey});
}

/// @nodoc
class _$BookModelCopyWithImpl<$Res, $Val extends BookModel>
    implements $BookModelCopyWith<$Res> {
  _$BookModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? authorId = null,
    Object? authorName = null,
    Object? description = null,
    Object? genre = null,
    Object? viewsCount = null,
    Object? likesCount = null,
    Object? coverColorHex = null,
    Object? isPremiumOnly = null,
    Object? rating = null,
    Object? timestamp = null,
    Object? s3PdfKey = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      authorId: null == authorId
          ? _value.authorId
          : authorId // ignore: cast_nullable_to_non_nullable
              as int,
      authorName: null == authorName
          ? _value.authorName
          : authorName // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      genre: null == genre
          ? _value.genre
          : genre // ignore: cast_nullable_to_non_nullable
              as String,
      viewsCount: null == viewsCount
          ? _value.viewsCount
          : viewsCount // ignore: cast_nullable_to_non_nullable
              as int,
      likesCount: null == likesCount
          ? _value.likesCount
          : likesCount // ignore: cast_nullable_to_non_nullable
              as int,
      coverColorHex: null == coverColorHex
          ? _value.coverColorHex
          : coverColorHex // ignore: cast_nullable_to_non_nullable
              as String,
      isPremiumOnly: null == isPremiumOnly
          ? _value.isPremiumOnly
          : isPremiumOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
      s3PdfKey: freezed == s3PdfKey
          ? _value.s3PdfKey
          : s3PdfKey // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BookModelImplCopyWith<$Res>
    implements $BookModelCopyWith<$Res> {
  factory _$$BookModelImplCopyWith(
          _$BookModelImpl value, $Res Function(_$BookModelImpl) then) =
      __$$BookModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String title,
      @JsonKey(name: 'author_id') int authorId,
      @JsonKey(name: 'author_name') String authorName,
      String description,
      String genre,
      @JsonKey(name: 'views_count') int viewsCount,
      @JsonKey(name: 'likes_count') int likesCount,
      @JsonKey(name: 'cover_color_hex') String coverColorHex,
      @JsonKey(name: 'is_premium_only') bool isPremiumOnly,
      double rating,
      int timestamp,
      @JsonKey(name: 's3_pdf_key') String? s3PdfKey});
}

/// @nodoc
class __$$BookModelImplCopyWithImpl<$Res>
    extends _$BookModelCopyWithImpl<$Res, _$BookModelImpl>
    implements _$$BookModelImplCopyWith<$Res> {
  __$$BookModelImplCopyWithImpl(
      _$BookModelImpl _value, $Res Function(_$BookModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? authorId = null,
    Object? authorName = null,
    Object? description = null,
    Object? genre = null,
    Object? viewsCount = null,
    Object? likesCount = null,
    Object? coverColorHex = null,
    Object? isPremiumOnly = null,
    Object? rating = null,
    Object? timestamp = null,
    Object? s3PdfKey = freezed,
  }) {
    return _then(_$BookModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      authorId: null == authorId
          ? _value.authorId
          : authorId // ignore: cast_nullable_to_non_nullable
              as int,
      authorName: null == authorName
          ? _value.authorName
          : authorName // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      genre: null == genre
          ? _value.genre
          : genre // ignore: cast_nullable_to_non_nullable
              as String,
      viewsCount: null == viewsCount
          ? _value.viewsCount
          : viewsCount // ignore: cast_nullable_to_non_nullable
              as int,
      likesCount: null == likesCount
          ? _value.likesCount
          : likesCount // ignore: cast_nullable_to_non_nullable
              as int,
      coverColorHex: null == coverColorHex
          ? _value.coverColorHex
          : coverColorHex // ignore: cast_nullable_to_non_nullable
              as String,
      isPremiumOnly: null == isPremiumOnly
          ? _value.isPremiumOnly
          : isPremiumOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
      s3PdfKey: freezed == s3PdfKey
          ? _value.s3PdfKey
          : s3PdfKey // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BookModelImpl implements _BookModel {
  const _$BookModelImpl(
      {required this.id,
      required this.title,
      @JsonKey(name: 'author_id') required this.authorId,
      @JsonKey(name: 'author_name') required this.authorName,
      required this.description,
      required this.genre,
      @JsonKey(name: 'views_count') required this.viewsCount,
      @JsonKey(name: 'likes_count') required this.likesCount,
      @JsonKey(name: 'cover_color_hex') required this.coverColorHex,
      @JsonKey(name: 'is_premium_only') required this.isPremiumOnly,
      required this.rating,
      required this.timestamp,
      @JsonKey(name: 's3_pdf_key') this.s3PdfKey});

  factory _$BookModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookModelImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  @JsonKey(name: 'author_id')
  final int authorId;
  @override
  @JsonKey(name: 'author_name')
  final String authorName;
  @override
  final String description;
  @override
  final String genre;
  @override
  @JsonKey(name: 'views_count')
  final int viewsCount;
  @override
  @JsonKey(name: 'likes_count')
  final int likesCount;
  @override
  @JsonKey(name: 'cover_color_hex')
  final String coverColorHex;
  @override
  @JsonKey(name: 'is_premium_only')
  final bool isPremiumOnly;
  @override
  final double rating;
  @override
  final int timestamp;
  @override
  @JsonKey(name: 's3_pdf_key')
  final String? s3PdfKey;

  @override
  String toString() {
    return 'BookModel(id: $id, title: $title, authorId: $authorId, authorName: $authorName, description: $description, genre: $genre, viewsCount: $viewsCount, likesCount: $likesCount, coverColorHex: $coverColorHex, isPremiumOnly: $isPremiumOnly, rating: $rating, timestamp: $timestamp, s3PdfKey: $s3PdfKey)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.authorId, authorId) ||
                other.authorId == authorId) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.genre, genre) || other.genre == genre) &&
            (identical(other.viewsCount, viewsCount) ||
                other.viewsCount == viewsCount) &&
            (identical(other.likesCount, likesCount) ||
                other.likesCount == likesCount) &&
            (identical(other.coverColorHex, coverColorHex) ||
                other.coverColorHex == coverColorHex) &&
            (identical(other.isPremiumOnly, isPremiumOnly) ||
                other.isPremiumOnly == isPremiumOnly) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.s3PdfKey, s3PdfKey) ||
                other.s3PdfKey == s3PdfKey));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      authorId,
      authorName,
      description,
      genre,
      viewsCount,
      likesCount,
      coverColorHex,
      isPremiumOnly,
      rating,
      timestamp,
      s3PdfKey);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BookModelImplCopyWith<_$BookModelImpl> get copyWith =>
      __$$BookModelImplCopyWithImpl<_$BookModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookModelImplToJson(
      this,
    );
  }
}

abstract class _BookModel implements BookModel {
  const factory _BookModel(
      {required final int id,
      required final String title,
      @JsonKey(name: 'author_id') required final int authorId,
      @JsonKey(name: 'author_name') required final String authorName,
      required final String description,
      required final String genre,
      @JsonKey(name: 'views_count') required final int viewsCount,
      @JsonKey(name: 'likes_count') required final int likesCount,
      @JsonKey(name: 'cover_color_hex') required final String coverColorHex,
      @JsonKey(name: 'is_premium_only') required final bool isPremiumOnly,
      required final double rating,
      required final int timestamp,
      @JsonKey(name: 's3_pdf_key') final String? s3PdfKey}) = _$BookModelImpl;

  factory _BookModel.fromJson(Map<String, dynamic> json) =
      _$BookModelImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  @JsonKey(name: 'author_id')
  int get authorId;
  @override
  @JsonKey(name: 'author_name')
  String get authorName;
  @override
  String get description;
  @override
  String get genre;
  @override
  @JsonKey(name: 'views_count')
  int get viewsCount;
  @override
  @JsonKey(name: 'likes_count')
  int get likesCount;
  @override
  @JsonKey(name: 'cover_color_hex')
  String get coverColorHex;
  @override
  @JsonKey(name: 'is_premium_only')
  bool get isPremiumOnly;
  @override
  double get rating;
  @override
  int get timestamp;
  @override
  @JsonKey(name: 's3_pdf_key')
  String? get s3PdfKey;
  @override
  @JsonKey(ignore: true)
  _$$BookModelImplCopyWith<_$BookModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
