import 'package:ax_potential/widgets/explore_plans_screen_widgets/custom_filter_icon_circle.dart';
import 'package:ax_potential/widgets/modal_bottom_sheets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CustomFilterIcon extends HookConsumerWidget {
  const CustomFilterIcon({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return GestureDetector(
      onTap: () {
        ModalBottomSheets.showFilterMaterialModalBottomSheet(context);
      },
      child: SizedBox(
        width: 17,
        child: Stack(alignment: Alignment.topRight, children: [
          SvgPicture.asset('assets/images/filter_icon.svg'),
          const Positioned(top: 5, right: 6, child: CustomFilterIconCircle()),
        ]),
      ),
    );
  }
}
