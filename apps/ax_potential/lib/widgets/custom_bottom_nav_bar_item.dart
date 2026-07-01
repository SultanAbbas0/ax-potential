import 'package:ax_potential/models/bottom_nav_bar_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Ignored because there is no need for class.
// ignore: prefer-static-class
BottomNavigationBarItem customBottomNavigationBarItem({
  required BottomNavBarItemModel item,
}) {
  return BottomNavigationBarItem(
    icon: CustomBottomNavBarItem(
      SvgPicture.asset(item.assetName, color: const Color(0xFF82868D)),
    ),
    label: item.label,
    activeIcon: CustomBottomNavBarItem(
      SvgPicture.asset(item.assetName, color: const Color(0xFFF5F7F9)),
    ),
  );
}

class CustomBottomNavBarItem extends StatelessWidget {
  const CustomBottomNavBarItem(
    this.child, {
    super.key,
  });
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25.h,
      margin: const EdgeInsets.only(bottom: 6),
      child: child,
    );
  }
}
