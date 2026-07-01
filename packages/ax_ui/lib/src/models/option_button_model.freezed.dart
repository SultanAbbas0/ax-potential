// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'option_button_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$OptionButtonModel {
  String get title => throw _privateConstructorUsedError;
  String get assetName => throw _privateConstructorUsedError;
  void Function(BuildContext) get tap => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $OptionButtonModelCopyWith<OptionButtonModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OptionButtonModelCopyWith<$Res> {
  factory $OptionButtonModelCopyWith(
          OptionButtonModel value, $Res Function(OptionButtonModel) then) =
      _$OptionButtonModelCopyWithImpl<$Res, OptionButtonModel>;
  @useResult
  $Res call(
      {String title,
      String assetName,
      void Function(BuildContext) tap,
      bool isSelected});
}

/// @nodoc
class _$OptionButtonModelCopyWithImpl<$Res, $Val extends OptionButtonModel>
    implements $OptionButtonModelCopyWith<$Res> {
  _$OptionButtonModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? assetName = null,
    Object? tap = null,
    Object? isSelected = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      assetName: null == assetName
          ? _value.assetName
          : assetName // ignore: cast_nullable_to_non_nullable
              as String,
      tap: null == tap
          ? _value.tap
          : tap // ignore: cast_nullable_to_non_nullable
              as void Function(BuildContext),
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_OptionButtonModelCopyWith<$Res>
    implements $OptionButtonModelCopyWith<$Res> {
  factory _$$_OptionButtonModelCopyWith(_$_OptionButtonModel value,
          $Res Function(_$_OptionButtonModel) then) =
      __$$_OptionButtonModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String assetName,
      void Function(BuildContext) tap,
      bool isSelected});
}

/// @nodoc
class __$$_OptionButtonModelCopyWithImpl<$Res>
    extends _$OptionButtonModelCopyWithImpl<$Res, _$_OptionButtonModel>
    implements _$$_OptionButtonModelCopyWith<$Res> {
  __$$_OptionButtonModelCopyWithImpl(
      _$_OptionButtonModel _value, $Res Function(_$_OptionButtonModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? assetName = null,
    Object? tap = null,
    Object? isSelected = null,
  }) {
    return _then(_$_OptionButtonModel(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      assetName: null == assetName
          ? _value.assetName
          : assetName // ignore: cast_nullable_to_non_nullable
              as String,
      tap: null == tap
          ? _value.tap
          : tap // ignore: cast_nullable_to_non_nullable
              as void Function(BuildContext),
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$_OptionButtonModel implements _OptionButtonModel {
  const _$_OptionButtonModel(
      {required this.title,
      required this.assetName,
      required this.tap,
      this.isSelected = false});

  @override
  final String title;
  @override
  final String assetName;
  @override
  final void Function(BuildContext) tap;
  @override
  @JsonKey()
  final bool isSelected;

  @override
  String toString() {
    return 'OptionButtonModel(title: $title, assetName: $assetName, tap: $tap, isSelected: $isSelected)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_OptionButtonModel &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.assetName, assetName) ||
                other.assetName == assetName) &&
            (identical(other.tap, tap) || other.tap == tap) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, assetName, tap, isSelected);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_OptionButtonModelCopyWith<_$_OptionButtonModel> get copyWith =>
      __$$_OptionButtonModelCopyWithImpl<_$_OptionButtonModel>(
          this, _$identity);
}

abstract class _OptionButtonModel implements OptionButtonModel {
  const factory _OptionButtonModel(
      {required final String title,
      required final String assetName,
      required final void Function(BuildContext) tap,
      final bool isSelected}) = _$_OptionButtonModel;

  @override
  String get title;
  @override
  String get assetName;
  @override
  void Function(BuildContext) get tap;
  @override
  bool get isSelected;
  @override
  @JsonKey(ignore: true)
  _$$_OptionButtonModelCopyWith<_$_OptionButtonModel> get copyWith =>
      throw _privateConstructorUsedError;
}
