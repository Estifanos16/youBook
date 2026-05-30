// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'author_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthorModel _$AuthorModelFromJson(Map<String, dynamic> json) {
  return _AuthorModel.fromJson(json);
}

/// @nodoc
mixin _$AuthorModel {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  int? get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  @JsonKey(name: 'subscribers_count')
  int get subscribersCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'views_count')
  int get viewsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'earnings_usd')
  double get earningsUsd => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_color_hex')
  String get avatarColorHex => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuthorModelCopyWith<AuthorModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthorModelCopyWith<$Res> {
  factory $AuthorModelCopyWith(
          AuthorModel value, $Res Function(AuthorModel) then) =
      _$AuthorModelCopyWithImpl<$Res, AuthorModel>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'user_id') int? userId,
      String name,
      String bio,
      @JsonKey(name: 'subscribers_count') int subscribersCount,
      @JsonKey(name: 'views_count') int viewsCount,
      @JsonKey(name: 'earnings_usd') double earningsUsd,
      @JsonKey(name: 'avatar_color_hex') String avatarColorHex});
}

/// @nodoc
class _$AuthorModelCopyWithImpl<$Res, $Val extends AuthorModel>
    implements $AuthorModelCopyWith<$Res> {
  _$AuthorModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? name = null,
    Object? bio = null,
    Object? subscribersCount = null,
    Object? viewsCount = null,
    Object? earningsUsd = null,
    Object? avatarColorHex = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      subscribersCount: null == subscribersCount
          ? _value.subscribersCount
          : subscribersCount // ignore: cast_nullable_to_non_nullable
              as int,
      viewsCount: null == viewsCount
          ? _value.viewsCount
          : viewsCount // ignore: cast_nullable_to_non_nullable
              as int,
      earningsUsd: null == earningsUsd
          ? _value.earningsUsd
          : earningsUsd // ignore: cast_nullable_to_non_nullable
              as double,
      avatarColorHex: null == avatarColorHex
          ? _value.avatarColorHex
          : avatarColorHex // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthorModelImplCopyWith<$Res>
    implements $AuthorModelCopyWith<$Res> {
  factory _$$AuthorModelImplCopyWith(
          _$AuthorModelImpl value, $Res Function(_$AuthorModelImpl) then) =
      __$$AuthorModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'user_id') int? userId,
      String name,
      String bio,
      @JsonKey(name: 'subscribers_count') int subscribersCount,
      @JsonKey(name: 'views_count') int viewsCount,
      @JsonKey(name: 'earnings_usd') double earningsUsd,
      @JsonKey(name: 'avatar_color_hex') String avatarColorHex});
}

/// @nodoc
class __$$AuthorModelImplCopyWithImpl<$Res>
    extends _$AuthorModelCopyWithImpl<$Res, _$AuthorModelImpl>
    implements _$$AuthorModelImplCopyWith<$Res> {
  __$$AuthorModelImplCopyWithImpl(
      _$AuthorModelImpl _value, $Res Function(_$AuthorModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? name = null,
    Object? bio = null,
    Object? subscribersCount = null,
    Object? viewsCount = null,
    Object? earningsUsd = null,
    Object? avatarColorHex = null,
  }) {
    return _then(_$AuthorModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      subscribersCount: null == subscribersCount
          ? _value.subscribersCount
          : subscribersCount // ignore: cast_nullable_to_non_nullable
              as int,
      viewsCount: null == viewsCount
          ? _value.viewsCount
          : viewsCount // ignore: cast_nullable_to_non_nullable
              as int,
      earningsUsd: null == earningsUsd
          ? _value.earningsUsd
          : earningsUsd // ignore: cast_nullable_to_non_nullable
              as double,
      avatarColorHex: null == avatarColorHex
          ? _value.avatarColorHex
          : avatarColorHex // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthorModelImpl implements _AuthorModel {
  const _$AuthorModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') this.userId,
      required this.name,
      required this.bio,
      @JsonKey(name: 'subscribers_count') required this.subscribersCount,
      @JsonKey(name: 'views_count') required this.viewsCount,
      @JsonKey(name: 'earnings_usd') required this.earningsUsd,
      @JsonKey(name: 'avatar_color_hex') required this.avatarColorHex});

  factory _$AuthorModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthorModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'user_id')
  final int? userId;
  @override
  final String name;
  @override
  final String bio;
  @override
  @JsonKey(name: 'subscribers_count')
  final int subscribersCount;
  @override
  @JsonKey(name: 'views_count')
  final int viewsCount;
  @override
  @JsonKey(name: 'earnings_usd')
  final double earningsUsd;
  @override
  @JsonKey(name: 'avatar_color_hex')
  final String avatarColorHex;

  @override
  String toString() {
    return 'AuthorModel(id: $id, userId: $userId, name: $name, bio: $bio, subscribersCount: $subscribersCount, viewsCount: $viewsCount, earningsUsd: $earningsUsd, avatarColorHex: $avatarColorHex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthorModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.subscribersCount, subscribersCount) ||
                other.subscribersCount == subscribersCount) &&
            (identical(other.viewsCount, viewsCount) ||
                other.viewsCount == viewsCount) &&
            (identical(other.earningsUsd, earningsUsd) ||
                other.earningsUsd == earningsUsd) &&
            (identical(other.avatarColorHex, avatarColorHex) ||
                other.avatarColorHex == avatarColorHex));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, name, bio,
      subscribersCount, viewsCount, earningsUsd, avatarColorHex);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthorModelImplCopyWith<_$AuthorModelImpl> get copyWith =>
      __$$AuthorModelImplCopyWithImpl<_$AuthorModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthorModelImplToJson(
      this,
    );
  }
}

abstract class _AuthorModel implements AuthorModel {
  const factory _AuthorModel(
      {required final int id,
      @JsonKey(name: 'user_id') final int? userId,
      required final String name,
      required final String bio,
      @JsonKey(name: 'subscribers_count') required final int subscribersCount,
      @JsonKey(name: 'views_count') required final int viewsCount,
      @JsonKey(name: 'earnings_usd') required final double earningsUsd,
      @JsonKey(name: 'avatar_color_hex')
      required final String avatarColorHex}) = _$AuthorModelImpl;

  factory _AuthorModel.fromJson(Map<String, dynamic> json) =
      _$AuthorModelImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'user_id')
  int? get userId;
  @override
  String get name;
  @override
  String get bio;
  @override
  @JsonKey(name: 'subscribers_count')
  int get subscribersCount;
  @override
  @JsonKey(name: 'views_count')
  int get viewsCount;
  @override
  @JsonKey(name: 'earnings_usd')
  double get earningsUsd;
  @override
  @JsonKey(name: 'avatar_color_hex')
  String get avatarColorHex;
  @override
  @JsonKey(ignore: true)
  _$$AuthorModelImplCopyWith<_$AuthorModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
