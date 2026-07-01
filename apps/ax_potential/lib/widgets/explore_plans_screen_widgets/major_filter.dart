import 'package:ax_potential/providers/providers.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MajorFilter extends HookConsumerWidget {
  const MajorFilter({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final filter = ref.watch(majorFilterProvider);
    return FilterStyling(
      filterType: 'Major',
      chosenFilter: filter,
    );
  }
}
