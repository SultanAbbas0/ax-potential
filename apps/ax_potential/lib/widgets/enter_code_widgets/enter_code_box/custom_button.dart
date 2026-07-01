import 'package:ax_potential/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CustomButton extends HookConsumerWidget {
  const CustomButton({required this.textController, super.key});
  final TextEditingController textController;
  @override
  Widget build(BuildContext context, ref) {
    return GestureDetector(
      onTap: () {
        ref.watch(codeProivder.notifier).state = textController.text;
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color.fromARGB(30, 66, 202, 144),
          borderRadius: BorderRadius.all(Radius.circular(4.r)),
        ),
        width: 64.w,
        height: 29.h,
        child: Text(
          'Show',
          style: TextStyle(
            color: const Color.fromARGB(100, 66, 202, 144),
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
