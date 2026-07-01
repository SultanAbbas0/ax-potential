import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Logo extends StatelessWidget {
  const Logo({required this.logoURL, super.key});
  final String logoURL;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF25262D),
        borderRadius: BorderRadius.all(Radius.circular(40.r)),
      ),
      width: 32.w,
      height: 33.h,
      child: SvgPicture.network(logoURL),
    );
  }
}
