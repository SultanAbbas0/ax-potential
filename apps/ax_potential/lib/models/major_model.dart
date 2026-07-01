import 'package:freezed_annotation/freezed_annotation.dart';

part 'major_model.freezed.dart';
part 'major_model.g.dart';

@freezed
class MajorModel with _$MajorModel {
  const factory MajorModel({
    required int id,
    required String name,
  }) = _MajorModel;
  factory MajorModel.fromJson(Map<String, Object?> json) =>
      _$MajorModelFromJson(json);
}
