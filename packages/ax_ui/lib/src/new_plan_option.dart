import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NewPlanOption extends StatelessWidget {
  const NewPlanOption({required this.newPlanOptionModel, super.key});
  final NewPlanOptionModel newPlanOptionModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        newPlanOptionModel.tap(context);
      },
      child: Container(
        padding: EdgeInsets.only(left: 16.w, top: 4.h),
        decoration: BoxDecoration(
          color: const Color(0xFF25262D),
          borderRadius: BorderRadius.all(Radius.circular(4.r)),
        ),
        width: 159.5.w,
        height: 146.h,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            alignment: Alignment.topRight,
            width: double.infinity,
            child: SvgPicture.asset(newPlanOptionModel.assetName),
          ),
          Container(
            margin: EdgeInsets.only(top: 24.27.h),
            child: Text(
              '${newPlanOptionModel.title}  >',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
