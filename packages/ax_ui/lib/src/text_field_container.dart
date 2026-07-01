import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextFieldContainer extends StatelessWidget {
  const TextFieldContainer({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border:
            const Border.fromBorderSide(BorderSide(color: Color(0xFF25262D))),
        borderRadius: BorderRadius.all(
          Radius.circular(4.r),
        ),
      ),
      width: double.infinity,
      height: 48.h,
      child: child,
    );
  }
}
