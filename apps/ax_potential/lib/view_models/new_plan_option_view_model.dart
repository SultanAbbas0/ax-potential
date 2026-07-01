import 'package:ax_potential/widgets/modal_bottom_sheets.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';

part 'new_plan_option_view_model.freezed.dart';

@freezed
class NewPlanOptionViewModel with _$NewPlanOptionViewModel {
  static final List<NewPlanOptionModel> newPlanOptions = [
    NewPlanOptionModel(
      title: 'Use template',
      assetName: 'assets/images/use_template.svg',
      tap: (BuildContext context) => GoRouter.of(context).push('/Explore'),
    ),
    NewPlanOptionModel(
      title: 'Start from scratch',
      assetName: 'assets/images/start_from_scratch.svg',
      tap: (BuildContext context) {
        return;
      },
    ),
    NewPlanOptionModel(
      title: 'Scan QR',
      assetName: 'assets/images/scan_qr.svg',
      tap: (BuildContext context) => context.go('/Scanner'),
    ),
    NewPlanOptionModel(
      title: 'Enter code',
      assetName: 'assets/images/enter_code.svg',
      tap: (BuildContext context) {
        ModalBottomSheets.showPlanCodeModalBottomSheet(context);
      },
    ),
  ];

  const factory NewPlanOptionViewModel() = _NewPlanOptionViewModel;
}
