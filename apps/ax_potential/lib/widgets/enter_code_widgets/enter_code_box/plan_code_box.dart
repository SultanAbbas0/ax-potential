import 'package:ax_potential/widgets/enter_code_widgets/enter_code_box/custom_button.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlanCodeBox extends HookWidget {
  const PlanCodeBox({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController();

    return Container(
      margin: EdgeInsets.only(top: 24.h),
      child: TextFieldContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(text: 'Enter plan code'),
                CustomTextField(textController: textController),
              ],
            ),
            CustomButton(textController: textController),
          ],
        ),
      ),
    );
  }
}
