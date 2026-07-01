import 'package:ax_potential/providers/providers.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/filter_modal_bottom_sheet_buttons_row.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/filter_modal_bottom_sheet_title.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:ax_ui/constants/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class FilterModalBottomSheet extends HookConsumerWidget {
  const FilterModalBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final majorProvider = ref.watch(majorsProvider);
    final universityProvider = ref.watch(universitiesProvider);

    return Container(
      height: 351.h,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.only(top: Spacing.mediumHeight),
            child: SvgPicture.asset('assets/images/rectangle.svg'),
          ),
          const FilterModalBottomSheetTitle(),
          SizedBox(height: Spacing.mediumHeight),
          universityProvider.when(
            data: (data) {
              final List names = data.map((e) => e.name).toList();
              names.insert(0, 'Any');

              return CustomDropdownButton(
                onChanged: (value) {
                  ref.watch(universityFilterProvider.notifier).state = value;
                },
                selectedValue: ref.watch(universityFilterProvider),
                items: names,
                labelText: 'School',
              );
            },
            error: (error, stackTrace) => Center(child: Text(error.toString())),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
          SizedBox(height: Spacing.mediumHeight),
          majorProvider.when(
            data: (data) {
              final List names = data.map((e) => e.name).toList();
              names.insert(0, 'Any');
              return CustomDropdownButton(
                onChanged: (value) {
                  ref.watch(majorFilterProvider.notifier).state = value;
                },
                selectedValue: ref.watch(majorFilterProvider),
                items: names,
                labelText: 'Major',
              );
            },
            error: (error, stackTrace) => Center(child: Text(error.toString())),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
          const FilterModalBottomSheetButtonsRow(),
        ],
      ),
    );
  }
}
