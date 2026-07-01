import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 11.h,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: const VerticalDivider(
        width: 0,
        thickness: 2,
      ),
    );
  }
}
