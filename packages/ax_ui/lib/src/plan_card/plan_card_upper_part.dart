import 'package:ax_ui/ax_ui.dart';
import 'package:ax_ui/src/plan_card/card_title.dart';
import 'package:ax_ui/src/plan_card/creator.dart';
import 'package:ax_ui/src/plan_card/logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlanCardUpperPart extends StatelessWidget {
  const PlanCardUpperPart({
    required this.planModel,
    super.key,
  });
  final PlanModel planModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardTitle(title: planModel.title),
            SizedBox(height: 4.h),
            Creator(creator: planModel.creator),
          ],
        ),
        Logo(logoURL: planModel.logo),
      ],
    );
  }
}
