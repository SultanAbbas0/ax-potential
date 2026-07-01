// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bottom_nav_bar_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$BottomNavBarItemModel {
  String get label => throw _privateConstructorUsedError;
  String get assetName => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $BottomNavBarItemModelCopyWith<BottomNavBarItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BottomNavBarItemModelCopyWith<$Res> {
  factory $BottomNavBarItemModelCopyWith(BottomNavBarItemModel value,
          $Res Function(BottomNavBarItemModel) then) =
      _$BottomNavBarItemModelCopyWithImpl<$Res, BottomNavBarItemModel>;
  @useResult
  $Res call({String label, String assetName});
}

/// @nodoc
class _$BottomNavBarItemModelCopyWithImpl<$Res,
        $Val extends BottomNavBarItemModel>
    implements $BottomNavBarItemModelCopyWith<$Res> {
  _$BottomNavBarItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? assetName = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      assetName: null == assetName
          ? _value.assetName
          : assetName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_BottomNavBarItemModelCopyWith<$Res>
    implements $BottomNavBarItemModelCopyWith<$Res> {
  factory _$$_BottomNavBarItemModelCopyWith(_$_BottomNavBarItemModel value,
          $Res Function(_$_BottomNavBarItemModel) then) =
      __$$_BottomNavBarItemModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String assetName});
}

/// @nodoc
class __$$_BottomNavBarItemModelCopyWithImpl<$Res>
    extends _$BottomNavBarItemModelCopyWithImpl<$Res, _$_BottomNavBarItemModel>
    implements _$$_BottomNavBarItemModelCopyWith<$Res> {
  __$$_BottomNavBarItemModelCopyWithImpl(_$_BottomNavBarItemModel _value,
      $Res Function(_$_BottomNavBarItemModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? assetName = null,
  }) {
    return _then(_$_BottomNavBarItemModel(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      assetName: null == assetName
          ? _value.assetName
          : assetName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$_BottomNavBarItemModel implements _BottomNavBarItemModel {
  const _$_BottomNavBarItemModel(
      {required this.label, required this.assetName});

  @override
  final String label;
  @override
  final String assetName;

  @override
  String toString() {
    return 'BottomNavBarItemModel(label: $label, assetName: $assetName)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_BottomNavBarItemModel &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.assetName, assetName) ||
                other.assetName == assetName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, label, assetName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_BottomNavBarItemModelCopyWith<_$_BottomNavBarItemModel> get copyWith =>
      __$$_BottomNavBarItemModelCopyWithImpl<_$_BottomNavBarItemModel>(
          this, _$identity);
}

abstract class _BottomNavBarItemModel implements BottomNavBarItemModel {
  const factory _BottomNavBarItemModel(
      {required final String label,
      required final String assetName}) = _$_BottomNavBarItemModel;

  @override
  String get label;
  @override
  String get assetName;
  @override
  @JsonKey(ignore: true)
  _$$_BottomNavBarItemModelCopyWith<_$_BottomNavBarItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}
