import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OptionButton extends StatelessWidget {
  const OptionButton({
    required this.optionButtonModel,
    required this.selectButton,
    super.key,
  });
  final OptionButtonModel optionButtonModel;
  final VoidCallback selectButton;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (() {
        optionButtonModel.tap(context);
        selectButton();
      }),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: optionButtonModel.isSelected ? const Color(0xFF25262D) : null,
          border: const Border.fromBorderSide(
            BorderSide(
              color: Color(0xFF25262D),
              width: 1,
            ),
          ),
          borderRadius: const BorderRadius.all(Radius.circular(4)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(optionButtonModel.assetName),
            SizedBox(height: 3.33.h),
            Text(
              optionButtonModel.title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
