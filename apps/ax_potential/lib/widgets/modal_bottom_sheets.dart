import 'dart:ui';

import 'package:ax_ui/constants/sizes.dart';
import 'package:ax_potential/widgets/add_plan_mobal_bottom_sheet/add_plan_modal_bottom_sheet_title.dart';
import 'package:ax_potential/widgets/add_plan_mobal_bottom_sheet/new_plan_options_grid_view.dart';
import 'package:ax_potential/widgets/enter_code_widgets/plan_code_modal_bottom_sheet.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/filter_modal_bottom_sheet.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ModalBottomSheets {
  static Future showFilterMaterialModalBottomSheet(BuildContext context) {
    return showMaterialModalBottomSheet(
      context: context,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 2,
            sigmaY: 2,
          ),
          child: const FilterModalBottomSheet(),
        );
      },
      backgroundColor: const Color(0xFF1C1D22),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(BorderRadiusSizes.medium),
          topRight: Radius.circular(BorderRadiusSizes.medium),
        ),
      ),
      barrierColor: const Color.fromARGB(40, 0, 0, 0),
    );
  }

  static Future showAddPlanMaterialModalBottomSheet(BuildContext context) {
    return showMaterialModalBottomSheet(
      context: context,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 2,
          sigmaY: 2,
        ),
        child: Container(
          height: 465.h,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              AddPlanModalBottomSheetTitle(),
              NewPlanOptionsGridView(),
              CustomNavigatorPopButton(text: 'Cancel'),
            ],
          ),
        ),
      ),
      backgroundColor: const Color(0xFF1C1D22),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(BorderRadiusSizes.medium),
          topRight: Radius.circular(BorderRadiusSizes.medium),
        ),
      ),
      barrierColor: const Color.fromARGB(60, 0, 0, 0),
      useRootNavigator: true,
    );
  }

  static Future showPlanCodeModalBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1C1D22),
              borderRadius: BorderRadius.all(Radius.circular(8.r)),
            ),
            height: 412.h + MediaQuery.of(context).viewInsets.bottom / 15,
            margin: EdgeInsets.only(left: 18.w, right: 17.w, bottom: 19.h),
            child: const PlanCodeModalBottomSheet(),
          ),
        );
      },
      backgroundColor: Colors.transparent,
      barrierColor: const Color.fromARGB(60, 0, 0, 0),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
    );
  }
}
