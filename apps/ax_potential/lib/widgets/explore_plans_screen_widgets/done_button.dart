import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DoneButton extends StatelessWidget {
  const DoneButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pop(),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: const Border.fromBorderSide(
            BorderSide(
              color: Color(0xFF25262D),
            ),
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(4.r),
          ),
        ),
        width: 191.w,
        height: 36.h,
        child: Text(
          'Done',
          style: TextStyle(
            color: const Color(0xFFF5F7F9),
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
