import 'package:ax_ui/ax_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
part 'option_buttons_view_model.freezed.dart';

@freezed
class OptionButtonsViewModel with _$OptionButtonsViewModel {
  static final List<OptionButtonModel> optionsList = [
    OptionButtonModel(
      title: 'Set goals',
      assetName: 'assets/images/set_goals.svg',
      tap: (context) {
        return;
      },
    ),
    OptionButtonModel(
      title: 'Predict grades',
      assetName: 'assets/images/predict_grades.svg',
      tap: (context) {
        return;
      },
    ),
    OptionButtonModel(
      title: 'Track progress',
      assetName: 'assets/images/track_progress.svg',
      tap: (context) {
        return;
      },
    ),
    OptionButtonModel(
      title: 'Track GPA',
      assetName: 'assets/images/track_gpa.svg',
      tap: (context) {
        return;
      },
    ),
    OptionButtonModel(
      title: 'Explore plans',
      assetName: 'assets/images/explore_plans.svg',
      tap: (BuildContext context) => GoRouter.of(context).push('/Explore'),
    ),
    OptionButtonModel(
      title: 'Share plans',
      assetName: 'assets/images/share_plans.svg',
      tap: (context) {
        return;
      },
    ),
  ];

  const OptionButtonsViewModel._();
  const factory OptionButtonsViewModel() = _OptionButtonsViewModel;

  static void selectButton(int oldSelectedID, int newSelectedID) {
    if (oldSelectedID != -1) {
      optionsList[oldSelectedID] =
          optionsList[oldSelectedID].copyWith(isSelected: false);
    }
    optionsList[newSelectedID] =
        optionsList[newSelectedID].copyWith(isSelected: true);
  }
}
