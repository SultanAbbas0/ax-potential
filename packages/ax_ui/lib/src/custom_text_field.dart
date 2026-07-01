import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    this.onChanged,
    required this.textController,
    this.obscureText = false,
    super.key,
  });
  final TextEditingController textController;
  final Function? onChanged;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220.w,
      child: TextField(
        controller: textController,
        decoration: const InputDecoration(
          isCollapsed: true,
          border: InputBorder.none,
        ),
        obscureText: obscureText,
        style: TextStyle(
          color: const Color(0xFFF5F7F9),
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
        onChanged: (value) {
          onChanged?.call(value);
        },
      ),
    );
  }
}
