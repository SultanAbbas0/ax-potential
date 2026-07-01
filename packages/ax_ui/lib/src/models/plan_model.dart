import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_model.freezed.dart';

@freezed
class PlanModel with _$PlanModel {
  const factory PlanModel({
    required int id,
    required String title,
    required String creator,
    required String university,
    required String major,
    required String logo,
    required int views,
    required int likes,
    required int shares,
  }) = _PlanModel;

  factory PlanModel.fromJson(Map<String, dynamic> json) {
    return PlanModel(
      id: json['id'] as int,
      title: json['title'] as String,
      creator: json['creator'] as String,
      university: json['universities']['name'] as String,
      major: json['majors']['name'] as String,
      logo: json['universities']['logo'] as String,
      views: json['views'] as int,
      likes: json['likes'] as int,
      shares: json['shares'] as int,
    );
  }
}
