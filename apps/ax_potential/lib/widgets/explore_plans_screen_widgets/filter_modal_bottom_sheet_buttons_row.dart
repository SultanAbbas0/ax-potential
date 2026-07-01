import 'package:ax_potential/widgets/explore_plans_screen_widgets/done_button.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/reset_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterModalBottomSheetButtonsRow extends StatelessWidget {
  const FilterModalBottomSheetButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        alignment: Alignment.bottomCenter,
        margin: EdgeInsets.only(bottom: 24.h),
        child: Row(
          children: [
            const ResetButton(),
            SizedBox(
              width: 12.w,
            ),
            const DoneButton(),
          ],
        ),
      ),
    );
  }
}
