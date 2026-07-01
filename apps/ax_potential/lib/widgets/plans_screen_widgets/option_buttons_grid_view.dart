import 'package:ax_potential/view_models/option_buttons_view_model.dart';
import 'package:flutter/material.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class OptionButtonsGridView extends HookWidget {
  const OptionButtonsGridView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final activeItemIndex = useState(-1);

    return Container(
      width: 327.w,
      height: 180.h,
      margin: EdgeInsets.only(top: 24.h),
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(0),
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 161.5.w / 57.h,
        children: OptionButtonsViewModel.optionsList
            .map((optionButtonModel) => OptionButton(
                  optionButtonModel: optionButtonModel,
                  selectButton: () {
                    final int optionButtonModelID = OptionButtonsViewModel
                        .optionsList
                        .indexOf(optionButtonModel);
                    OptionButtonsViewModel.selectButton(
                      activeItemIndex.value,
                      optionButtonModelID,
                    );
                    activeItemIndex.value = optionButtonModelID;
                  },
                ))
            .toList(),
      ),
    );
  }
}
