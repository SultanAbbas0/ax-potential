import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Creator extends StatelessWidget {
  const Creator({required this.creator, super.key});
  final String creator;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color.fromARGB(50, 200, 177, 98),
        borderRadius: BorderRadius.all(Radius.circular(4.r)),
      ),
      width: 59.w,
      height: 13.h,
      margin: EdgeInsets.only(top: 4.h),
      child: Text(
        creator,
        style: const TextStyle(
          color: Color(0xFFC8B162),
          fontSize: 8,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
