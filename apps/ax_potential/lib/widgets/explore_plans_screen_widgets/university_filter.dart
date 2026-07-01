import 'package:ax_potential/providers/providers.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UniversityFilter extends HookConsumerWidget {
  const UniversityFilter({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final filter = ref.watch(universityFilterProvider);
    return FilterStyling(
      filterType: 'School',
      chosenFilter: filter,
    );
  }
}
