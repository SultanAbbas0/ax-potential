import 'package:ax_potential/providers/providers.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/custom_filter_icon.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SearchPlanBox extends HookConsumerWidget {
  const SearchPlanBox({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final textController = useTextEditingController();

    return Container(
      margin: EdgeInsets.only(top: 24.h),
      child: TextFieldContainer(
        child: Row(
          children: [
            SizedBox(
              width: 13.w,
            ),
            SvgPicture.asset('assets/images/search_icon.svg'),
            SizedBox(
              width: 7.5.w,
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(text: 'Search plans'),
                CustomTextField(
                  onChanged: (value) {
                    ref.watch(searchPlanProvider.notifier).state = value;
                  },
                  textController: textController,
                ),
              ],
            ),
            SizedBox(
              width: 40.w,
            ),
            const CustomFilterIcon(),
          ],
        ),
      ),
    );
  }
}
