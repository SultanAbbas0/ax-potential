import 'package:ax_ui/src/models/plan_details_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Details extends StatelessWidget {
  const Details({required this.planDetailsModel, super.key});
  final PlanDetailsModel planDetailsModel;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 16.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            planDetailsModel.assetName,
            package: 'ax_ui',
          ),
          SizedBox(width: 6.w),
          Container(
            padding: EdgeInsets.only(top: 1.5.h),
            child: Text(
              planDetailsModel.text,
              style: TextStyle(
                color: const Color(0xFF82868D),
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
