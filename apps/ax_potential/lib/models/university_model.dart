import 'package:freezed_annotation/freezed_annotation.dart';

part 'university_model.freezed.dart';
part 'university_model.g.dart';

@freezed
class UniversityModel with _$UniversityModel {
  const factory UniversityModel({
    required int id,
    required String name,
    required String logo,
  }) = _UniversityModel;
  factory UniversityModel.fromJson(Map<String, Object?> json) =>
      _$UniversityModelFromJson(json);
}
