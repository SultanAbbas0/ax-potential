import 'package:freezed_annotation/freezed_annotation.dart';

part 'bottom_nav_bar_item_model.freezed.dart';

@freezed
class BottomNavBarItemModel with _$BottomNavBarItemModel {
  const factory BottomNavBarItemModel({
    required String label,
    required String assetName,
  }) = _BottomNavBarItemModel;
}
