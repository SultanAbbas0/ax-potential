import 'package:ax_potential/view_models/new_plan_option_view_model.dart';
import 'package:flutter/material.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewPlanOptionsGridView extends StatelessWidget {
  const NewPlanOptionsGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 310.h,
      margin: EdgeInsets.only(top: 24.h),
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 8,
        childAspectRatio: 159.5.w / 146.h,
        children: NewPlanOptionViewModel.newPlanOptions
            .map((newPlanOptionModel) =>
                NewPlanOption(newPlanOptionModel: newPlanOptionModel))
            .toList(),
      ),
    );
  }
}
