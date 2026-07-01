// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$PlanDetailsModel {
  String get assetName => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PlanDetailsModelCopyWith<PlanDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlanDetailsModelCopyWith<$Res> {
  factory $PlanDetailsModelCopyWith(
          PlanDetailsModel value, $Res Function(PlanDetailsModel) then) =
      _$PlanDetailsModelCopyWithImpl<$Res, PlanDetailsModel>;
  @useResult
  $Res call({String assetName, String text});
}

/// @nodoc
class _$PlanDetailsModelCopyWithImpl<$Res, $Val extends PlanDetailsModel>
    implements $PlanDetailsModelCopyWith<$Res> {
  _$PlanDetailsModelCopyWithImpl(this._value, this._then);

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
abstract class _$$_PlanDetailsModelCopyWith<$Res>
    implements $PlanDetailsModelCopyWith<$Res> {
  factory _$$_PlanDetailsModelCopyWith(
          _$_PlanDetailsModel value, $Res Function(_$_PlanDetailsModel) then) =
      __$$_PlanDetailsModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String assetName, String text});
}

/// @nodoc
class __$$_PlanDetailsModelCopyWithImpl<$Res>
    extends _$PlanDetailsModelCopyWithImpl<$Res, _$_PlanDetailsModel>
    implements _$$_PlanDetailsModelCopyWith<$Res> {
  __$$_PlanDetailsModelCopyWithImpl(
      _$_PlanDetailsModel _value, $Res Function(_$_PlanDetailsModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetName = null,
    Object? text = null,
  }) {
    return _then(_$_PlanDetailsModel(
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

class _$_PlanDetailsModel implements _PlanDetailsModel {
  const _$_PlanDetailsModel({required this.assetName, required this.text});

  @override
  final String assetName;
  @override
  final String text;

  @override
  String toString() {
    return 'PlanDetailsModel(assetName: $assetName, text: $text)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_PlanDetailsModel &&
            (identical(other.assetName, assetName) ||
                other.assetName == assetName) &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, assetName, text);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_PlanDetailsModelCopyWith<_$_PlanDetailsModel> get copyWith =>
      __$$_PlanDetailsModelCopyWithImpl<_$_PlanDetailsModel>(this, _$identity);
}

abstract class _PlanDetailsModel implements PlanDetailsModel {
  const factory _PlanDetailsModel(
      {required final String assetName,
      required final String text}) = _$_PlanDetailsModel;

  @override
  String get assetName;
  @override
  String get text;
  @override
  @JsonKey(ignore: true)
  _$$_PlanDetailsModelCopyWith<_$_PlanDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}
