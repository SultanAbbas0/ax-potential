import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'option_button_model.freezed.dart';

@freezed
class OptionButtonModel with _$OptionButtonModel {
  const factory OptionButtonModel({
    required String title,
    required String assetName,
    required void Function(BuildContext context) tap,
    @Default(false) bool isSelected,
  }) = _OptionButtonModel;
}
