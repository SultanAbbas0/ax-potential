import 'package:ax_potential/models/bottom_nav_bar_item_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
part 'bottom_nav_bar_items_view_model.freezed.dart';

@freezed
class BottomNavBarItemsViewModel with _$BottomNavBarItemsViewModel {
  static const List<BottomNavBarItemModel> itemsList = [
    BottomNavBarItemModel(
      label: 'Dashboard',
      assetName: 'assets/images/dashboard.svg',
    ),
    BottomNavBarItemModel(
      label: 'Tasks',
      assetName: 'assets/images/tasks.svg',
    ),
    BottomNavBarItemModel(
      label: 'Schedule',
      assetName: 'assets/images/schedule.svg',
    ),
    BottomNavBarItemModel(
      label: 'Plans',
      assetName: 'assets/images/plans.svg',
    ),
    BottomNavBarItemModel(
      label: 'Settings',
      assetName: 'assets/images/settings.svg',
    ),
  ];
  const BottomNavBarItemsViewModel._();
  const factory BottomNavBarItemsViewModel() = _BottomNavBarItemsViewModel;

  static int calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).location;
    if (location == '/Dashboard') {
      return 0;
    }
    if (location == '/Tasks') {
      return 1;
    }
    if (location == '/Schedule') {
      return 2;
    }
    if (location == '/Plans') {
      return 3;
    }
    if (location == '/Settings') {
      return 4;
    }
    return 3;
  }

  static void onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        GoRouter.of(context).go('/Dashboard');
        break;
      case 1:
        GoRouter.of(context).go('/Tasks');
        break;
      case 2:
        GoRouter.of(context).go('/Schedule');
        break;
      case 3:
        GoRouter.of(context).go('/Plans');
        break;
      case 4:
        GoRouter.of(context).go('/Settings');
        break;
    }
  }
}
