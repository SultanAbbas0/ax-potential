import 'package:ax_potential/widgets/plans_screen_widgets/heading.dart';
import 'package:ax_potential/widgets/plans_screen_widgets/add_plan_button.dart';
import 'package:ax_potential/widgets/plans_screen_widgets/option_buttons_grid_view.dart';
import 'package:ax_potential/widgets/plans_screen_widgets/plans_screen_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ax_ui/ax_ui.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ScreenTitle('Plans'),
            Heading(),
            PlansScreenImage(),
            OptionButtonsGridView(),
            AddPlanButton(),
          ],
        ),
      ),
      backgroundColor: const Color(0xFF1C1D22),
    );
  }
}
