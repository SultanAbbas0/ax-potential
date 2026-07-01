import 'package:ax_ui/src/models/plan_model.dart';
import 'package:ax_ui/src/models/plan_details_model.dart';
import 'package:ax_ui/src/plan_card/details.dart';
import 'package:ax_ui/src/plan_card/socials_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ax_ui/src/plan_card/plan_card_upper_part.dart';

class PlanCard extends StatelessWidget {
  const PlanCard({required this.planModel, super.key});
  final PlanModel planModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        border:
            const Border.fromBorderSide(BorderSide(color: Color(0xFF25262D))),
        borderRadius: BorderRadius.all(Radius.circular(4.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PlanCardUpperPart(planModel: planModel),
          Container(
            margin: EdgeInsets.only(top: 12.h),
            child: Details(
              planDetailsModel: PlanDetailsModel(
                assetName: 'lib/src/assets/images/university.svg',
                text: planModel.university,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 8.h),
            child: Details(
              planDetailsModel: PlanDetailsModel(
                assetName: 'lib/src/assets/images/major.svg',
                text: planModel.major,
              ),
            ),
          ),
          SocialsRow(
            planID: planModel.id,
            views: planModel.views,
            likes: planModel.likes,
            shares: planModel.shares,
          ),
        ],
      ),
    );
  }
}
