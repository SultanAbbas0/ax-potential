import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowMyCodeButton extends StatelessWidget {
  const ShowMyCodeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.go('/UserQRcode');
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1D22),
          border: const Border.fromBorderSide(
            BorderSide(
              color: Color(0xFF25262D),
            ),
          ),
          borderRadius: BorderRadius.all(Radius.circular(4.r)),
        ),
        width: 219.w,
        height: 36.h,
        child: Text(
          'Show my code',
          style: TextStyle(
            color: const Color(0xFFF5F7F9),
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
