import 'package:ax_ui/src/models/social_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Social extends StatelessWidget {
  const Social({
    required this.socialModel,
    this.textColor = const Color(0xFF82868D),
    this.iconColor,
    super.key,
  });
  final SocialModel socialModel;
  final Color? iconColor;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SvgPicture.asset(
          socialModel.assetName,
          package: 'ax_ui',
          color: iconColor,
        ),
        SizedBox(
          width: 5.w,
        ),
        Text(
          socialModel.text,
          style: TextStyle(
            color: textColor,
            fontSize: 10.sp,
          ),
        ),
      ],
    );
  }
}
