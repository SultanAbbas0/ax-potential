import 'package:ax_potential/providers/providers.dart';
import 'package:ax_potential/widgets/enter_code_widgets/enter_code_box/plan_code_box.dart';
import 'package:ax_potential/widgets/enter_code_widgets/no_data.dart';
import 'package:ax_potential/widgets/enter_code_widgets/plan_code_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PlanCodeModalBottomSheet extends HookConsumerWidget {
  const PlanCodeModalBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final plan = ref.watch(planProvider);
    final code = ref.read(codeProivder);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PlanCodeTitle(),
          const PlanCodeBox(),
          if (code != '')
            plan.when(
              data: (data) {
                {
                  if (data == null) {
                    return const NoData();
                  }
                  return Container(
                    margin: EdgeInsets.only(top: 24.h),
                    child: PlanCard(
                      planModel: data,
                    ),
                  );
                }
              },
              loading: () => Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(top: 50.h),
                child: const CircularProgressIndicator(),
              ),
              error: (error, stackTrace) => Container(),
            ),
          Expanded(
            child: Container(
              alignment: Alignment.bottomCenter,
              margin: EdgeInsets.only(bottom: 16.h),
              child: CustomNavigatorPopButton(
                text: 'Cancel',
                tap: () {
                  return;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
