// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'social_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$SocialModel {
  String get assetName => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SocialModelCopyWith<SocialModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SocialModelCopyWith<$Res> {
  factory $SocialModelCopyWith(
          SocialModel value, $Res Function(SocialModel) then) =
      _$SocialModelCopyWithImpl<$Res, SocialModel>;
  @useResult
  $Res call({String assetName, String text});
}

/// @nodoc
class _$SocialModelCopyWithImpl<$Res, $Val extends SocialModel>
    implements $SocialModelCopyWith<$Res> {
  _$SocialModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetName = null,
    Object? text = null,
  }) {
    return _then(_value.copyWith(
      assetName: null == assetName
          ? _value.assetName
          : assetName // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_SocialModelCopyWith<$Res>
    implements $SocialModelCopyWith<$Res> {
  factory _$$_SocialModelCopyWith(
          _$_SocialModel value, $Res Function(_$_SocialModel) then) =
      __$$_SocialModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String assetName, String text});
}

/// @nodoc
class __$$_SocialModelCopyWithImpl<$Res>
    extends _$SocialModelCopyWithImpl<$Res, _$_SocialModel>
    implements _$$_SocialModelCopyWith<$Res> {
  __$$_SocialModelCopyWithImpl(
      _$_SocialModel _value, $Res Function(_$_SocialModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetName = null,
    Object? text = null,
  }) {
    return _then(_$_SocialModel(
      assetName: null == assetName
          ? _value.assetName
          : assetName // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$_SocialModel implements _SocialModel {
  const _$_SocialModel({required this.assetName, required this.text});

  @override
  final String assetName;
  @override
  final String text;

  @override
  String toString() {
    return 'SocialModel(assetName: $assetName, text: $text)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_SocialModel &&
            (identical(other.assetName, assetName) ||
                other.assetName == assetName) &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, assetName, text);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_SocialModelCopyWith<_$_SocialModel> get copyWith =>
      __$$_SocialModelCopyWithImpl<_$_SocialModel>(this, _$identity);
}

abstract class _SocialModel implements SocialModel {
  const factory _SocialModel(
      {required final String assetName,
      required final String text}) = _$_SocialModel;

  @override
  String get assetName;
  @override
  String get text;
  @override
  @JsonKey(ignore: true)
  _$$_SocialModelCopyWith<_$_SocialModel> get copyWith =>
      throw _privateConstructorUsedError;
}
