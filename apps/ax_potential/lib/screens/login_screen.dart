import 'package:ax_potential/repositories/auth_repository.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isLoading = useState(false);
    final errorMessage = useState<String?>(null);

    Future<void> signIn() async {
      isLoading.value = true;
      errorMessage.value = null;
      try {
        await AuthRepository.signIn(
          emailController.text.trim(),
          passwordController.text,
        );
        if (context.mounted) context.go('/Plans');
      } catch (_) {
        errorMessage.value = 'Invalid email or password';
      } finally {
        isLoading.value = false;
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFF1C1D22),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const ScreenTitle('Log In'),
              SizedBox(height: 24.h),
              TextFieldContainer(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomLabel(text: 'Email'),
                      CustomTextField(textController: emailController),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              TextFieldContainer(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomLabel(text: 'Password'),
                      CustomTextField(
                        textController: passwordController,
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
              ),
              if (errorMessage.value != null) ...[
                SizedBox(height: 12.h),
                Text(
                  errorMessage.value!,
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ],
              SizedBox(height: 24.h),
              GestureDetector(
                onTap: isLoading.value ? null : signIn,
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(30, 66, 202, 144),
                    borderRadius: BorderRadius.all(Radius.circular(4.r)),
                  ),
                  child: isLoading.value
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color.fromARGB(255, 66, 202, 144),
                          ),
                        )
                      : Text(
                          'Sign In',
                          style: TextStyle(
                            color: const Color.fromARGB(100, 66, 202, 144),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
