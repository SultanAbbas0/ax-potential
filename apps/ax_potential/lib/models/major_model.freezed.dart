// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'major_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

MajorModel _$MajorModelFromJson(Map<String, dynamic> json) {
  return _MajorModel.fromJson(json);
}

/// @nodoc
mixin _$MajorModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MajorModelCopyWith<MajorModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MajorModelCopyWith<$Res> {
  factory $MajorModelCopyWith(
          MajorModel value, $Res Function(MajorModel) then) =
      _$MajorModelCopyWithImpl<$Res, MajorModel>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$MajorModelCopyWithImpl<$Res, $Val extends MajorModel>
    implements $MajorModelCopyWith<$Res> {
  _$MajorModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_MajorModelCopyWith<$Res>
    implements $MajorModelCopyWith<$Res> {
  factory _$$_MajorModelCopyWith(
          _$_MajorModel value, $Res Function(_$_MajorModel) then) =
      __$$_MajorModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$_MajorModelCopyWithImpl<$Res>
    extends _$MajorModelCopyWithImpl<$Res, _$_MajorModel>
    implements _$$_MajorModelCopyWith<$Res> {
  __$$_MajorModelCopyWithImpl(
      _$_MajorModel _value, $Res Function(_$_MajorModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$_MajorModel(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_MajorModel implements _MajorModel {
  const _$_MajorModel({required this.id, required this.name});

  factory _$_MajorModel.fromJson(Map<String, dynamic> json) =>
      _$$_MajorModelFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'MajorModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_MajorModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_MajorModelCopyWith<_$_MajorModel> get copyWith =>
      __$$_MajorModelCopyWithImpl<_$_MajorModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_MajorModelToJson(
      this,
    );
  }
}

abstract class _MajorModel implements MajorModel {
  const factory _MajorModel(
      {required final int id, required final String name}) = _$_MajorModel;

  factory _MajorModel.fromJson(Map<String, dynamic> json) =
      _$_MajorModel.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$_MajorModelCopyWith<_$_MajorModel> get copyWith =>
      throw _privateConstructorUsedError;
}
