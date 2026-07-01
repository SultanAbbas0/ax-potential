import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ax_ui/constants/sizes.dart';

class FilterStyling extends StatelessWidget {
  const FilterStyling({
    required this.filterType,
    required this.chosenFilter,
    super.key,
  });
  final String filterType;
  final String chosenFilter;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: const Color(0xFF25262D),
        border: const Border.fromBorderSide(
          BorderSide(
            color: Color(0xFF373943),
          ),
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(4.r),
        ),
      ),
      height: 25.h,
      child: RichText(
        text: TextSpan(
          text: '$filterType: ',
          style: TextStyle(
            color: const Color(0xFF5C5F63),
            fontSize: FontSizes.verySmall,
            fontWeight: FontWeight.w400,
          ),
          children: [
            TextSpan(
              text: chosenFilter,
              style: TextStyle(
                color: const Color(0xFF42CA90),
                fontSize: FontSizes.verySmall,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
