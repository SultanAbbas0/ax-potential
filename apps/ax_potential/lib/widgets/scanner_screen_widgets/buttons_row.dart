import 'package:ax_potential/widgets/scanner_screen_widgets/custom_close_button.dart';
import 'package:ax_potential/widgets/scanner_screen_widgets/show_my_code_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CustomCloseButton(),
        SizedBox(
          width: 8.w,
        ),
        const ShowMyCodeButton(),
      ],
    );
  }
}
