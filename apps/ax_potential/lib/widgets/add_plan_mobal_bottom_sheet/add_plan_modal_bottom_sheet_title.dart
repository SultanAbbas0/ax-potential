import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddPlanModalBottomSheetTitle extends StatelessWidget {
  const AddPlanModalBottomSheetTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 24.h),
      child: Text(
        'Add new plan',
        style: TextStyle(
          color: const Color(0xFFF5F7F9),
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
