import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterModalBottomSheetTitle extends StatelessWidget {
  const FilterModalBottomSheetTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 24.h),
      child: Text(
        'Filter',
        style: TextStyle(
          color: const Color(0xFFF5F7F9),
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
