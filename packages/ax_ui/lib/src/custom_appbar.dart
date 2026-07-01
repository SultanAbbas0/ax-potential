import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({required this.title, super.key});
  final String title;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Container(
        margin: EdgeInsets.only(left: 24.w),
        child: Row(children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: SvgPicture.asset('assets/images/back_button.svg'),
          ),
          SizedBox(width: 12.w),
          Text(
            title,
            style: TextStyle(
              color: const Color(0xFFF5F7F9),
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ]),
      ),
      elevation: 0,
      titleSpacing: 0.w,
    );
  }
}
