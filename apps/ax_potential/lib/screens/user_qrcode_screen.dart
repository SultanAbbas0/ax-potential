import 'package:ax_potential/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

class UserQRcodeScreen extends StatelessWidget {
  const UserQRcodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userUID = AuthRepository.getCurrentUserUID();
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (userUID != null)
              QrImageView(
                data: userUID,
              ),
            if (userUID == null)
              QrImageView(
                data: 'NO DATA',
              ),
            GestureDetector(
              onTap: () => context.go('/Scanner'),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF1C1D22),
                  border: const Border.fromBorderSide(
                    BorderSide(
                      color: Color(0xFF25262D),
                    ),
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(4.r)),
                ),
                width: 100.w,
                height: 36.h,
                child: Text(
                  'Close',
                  style: TextStyle(
                    color: const Color(0xFFF5F7F9),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
