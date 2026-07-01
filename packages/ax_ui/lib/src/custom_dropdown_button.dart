import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomDropdownButton extends StatelessWidget {
  const CustomDropdownButton({
    this.onChanged,
    required this.selectedValue,
    required this.items,
    required this.labelText,
    super.key,
  });
  final List items;
  final String labelText;
  final Function? onChanged;
  final String selectedValue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 16.w),
      decoration: BoxDecoration(
        border:
            const Border.fromBorderSide(BorderSide(color: Color(0xFF25262D))),
        borderRadius: BorderRadius.all(Radius.circular(4.r)),
      ),
      child: DropdownButtonFormField(
        items: items.map((data) {
          return DropdownMenuItem(value: data, child: Text(data));
        }).toList(),
        value: selectedValue,
        onChanged: (value) {
          onChanged?.call(value.toString());
        },
        style: const TextStyle(color: Colors.white),
        icon: SvgPicture.asset(
          'lib/src/assets/images/dropdown_icon.svg',
          package: 'ax_ui',
        ),
        dropdownColor: const Color(0xFF25262D),
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(
            color: const Color(0xFF82868D),
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
          isDense: true,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
