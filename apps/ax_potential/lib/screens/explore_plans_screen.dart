import 'package:ax_potential/providers/providers.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/major_filter.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/search_plan_box.dart';
import 'package:ax_potential/widgets/explore_plans_screen_widgets/university_filter.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:ax_ui/constants/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ExplorePlansScreen extends HookConsumerWidget {
  const ExplorePlansScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    // Load filter data.
    ref.read(majorsProvider);
    ref.read(universitiesProvider);

    final plansProivder = ref.watch(searchedPlansProvider);
    final majorsFilterProvider = ref.watch(majorFilterProvider);
    final universitiesFilterProvider = ref.watch(universityFilterProvider);
    return Scaffold(
      appBar: const CustomAppBar(title: '💫 Explore plans'),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.w),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(
              child: SearchPlanBox(),
            ),
            if (majorsFilterProvider != 'Any')
              // Align so the SliverToBoxAdapter take the width of child.
              SliverToBoxAdapter(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.only(top: Spacing.smallHeight),
                    child: const MajorFilter(),
                  ),
                ),
              ),
            if (universitiesFilterProvider != 'Any')
              SliverToBoxAdapter(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.only(top: Spacing.smallHeight),
                    child: const UniversityFilter(),
                  ),
                ),
              ),
            SliverToBoxAdapter(
              child: SizedBox(height: 24.h),
            ),
            ...plansProivder.when(
              data: (data) {
                return data
                    .map(
                      (planModel) => SliverToBoxAdapter(
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          child: PlanCard(planModel: planModel),
                        ),
                      ),
                    )
                    .toList();
              },
              error: (error, stackTrace) => [],
              loading: () => [],
            ),
          ],
        ),
      ),
    );
  }
}
