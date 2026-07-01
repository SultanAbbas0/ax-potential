import 'package:ax_potential/widgets/modal_bottom_sheets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddPlanButton extends HookWidget {
  const AddPlanButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (() {
        ModalBottomSheets.showAddPlanMaterialModalBottomSheet(context);
      }),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(66, 202, 144, 0.3),
          borderRadius: BorderRadius.all(Radius.circular(4.r)),
        ),
        width: double.infinity,
        height: 32.h,
        margin: EdgeInsets.only(top: 24.h),
        child: Text(
          'Add my first plan',
          style: TextStyle(
            color: const Color(0xFF42CA90),
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
