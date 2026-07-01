import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_details_model.freezed.dart';

@freezed
class PlanDetailsModel with _$PlanDetailsModel {
  const factory PlanDetailsModel({
    required String assetName,
    required String text,
  }) = _PlanDetailsModel;
}
