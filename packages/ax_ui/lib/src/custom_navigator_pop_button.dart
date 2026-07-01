import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomNavigatorPopButton extends StatelessWidget {
  const CustomNavigatorPopButton({required this.text, this.tap, super.key});
  final String text;
  final Function? tap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (() {
        tap?.call();

        Navigator.of(context).pop();
      }),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1D22),
          border:
              const Border.fromBorderSide(BorderSide(color: Color(0xFF25262D))),
          borderRadius: BorderRadius.all(
            Radius.circular(4.r),
          ),
        ),
        width: double.infinity,
        height: 36.h,
        margin: EdgeInsets.only(top: 31.h),
        child: Text(
          text,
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
