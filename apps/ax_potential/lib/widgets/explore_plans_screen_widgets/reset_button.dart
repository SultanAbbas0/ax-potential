import 'package:ax_potential/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ResetButton extends HookConsumerWidget {
  const ResetButton({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return GestureDetector(
      onTap: () {
        ref.read(majorFilterProvider.notifier).state = 'Any';
        ref.read(universityFilterProvider.notifier).state = 'Any';
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color.fromARGB(60, 223, 105, 106),
          borderRadius: BorderRadius.all(
            Radius.circular(4.r),
          ),
        ),
        width: 124.w,
        height: 36.h,
        child: Text(
          'Reset',
          style: TextStyle(
            color: const Color(0xFFDF696A),
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
