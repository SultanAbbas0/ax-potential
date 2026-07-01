import 'package:ax_ui/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoData extends StatelessWidget {
  const NoData({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: 78.5.w,
        top: 24.h,
      ),
      child: Column(
        children: [
          SvgPicture.asset('assets/images/no_plan.svg'),
          SizedBox(
            height: 12.h,
          ),
          Text(
            'No plan found 😥',
            style: TextStyle(
              color: const Color(0xFFF5F7F9),
              fontSize: FontSizes.medium,
            ),
          ),
          Text(
            'Try another code please!',
            style: TextStyle(
              color: const Color(0xFFF5F7F9),
              fontSize: FontSizes.medium,
            ),
          ),
        ],
      ),
    );
  }
}
