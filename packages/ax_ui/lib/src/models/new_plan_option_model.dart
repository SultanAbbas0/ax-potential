import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_plan_option_model.freezed.dart';

@freezed
class NewPlanOptionModel with _$NewPlanOptionModel {
  const factory NewPlanOptionModel({
    required String title,
    required String assetName,
    required void Function(BuildContext context) tap,
  }) = _NewPlanOptionModel;
}
