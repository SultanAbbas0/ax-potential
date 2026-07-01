import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PlansScreenImage extends StatelessWidget {
  const PlansScreenImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.only(top: 24.h),
      child: SvgPicture.asset(
        'assets/images/Frame.svg',
      ),
    );
  }
}
