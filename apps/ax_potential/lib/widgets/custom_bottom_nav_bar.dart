import 'package:ax_ui/constants/sizes.dart';
import 'package:ax_potential/view_models/bottom_nav_bar_items_view_model.dart';
import 'package:ax_potential/widgets/custom_bottom_nav_bar_item.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // Height should be 89 but emulator screen is very small.
      child: BottomNavigationBar(
        items: BottomNavBarItemsViewModel.itemsList.map((item) {
          return customBottomNavigationBarItem(item: item);
        }).toList(),
        onTap: (value) =>
            BottomNavBarItemsViewModel.onItemTapped(value, context),
        currentIndex:
            BottomNavBarItemsViewModel.calculateSelectedIndex(context),
        elevation: 1,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1C1D22),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color.fromRGBO(130, 134, 141, 1),
        selectedFontSize: FontSizes.verySmall,
        unselectedFontSize: FontSizes.verySmall,
      ),
    );
  }
}
