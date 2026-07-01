import 'package:ax_potential/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CustomFilterIconCircle extends HookConsumerWidget {
  const CustomFilterIconCircle({super.key});

  @override
  Widget build(BuildContext context, ref) {
    int counter = 0;
    final majorsFilterProvider = ref.watch(majorFilterProvider);
    final universitiesFilterProvider = ref.watch(universityFilterProvider);
    majorsFilterProvider != 'Any' ? counter++ : null;
    universitiesFilterProvider != 'Any' ? counter++ : null;

    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Color(0xFF42CA90),
        shape: BoxShape.circle,
      ),
      width: 11.w,
      height: 11.h,
      child: Text(counter.toString(), style: TextStyle(fontSize: 10.sp)),
    );
  }
}
