import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/Routs/routs.dart';
import '../../../Utils/images.dart';
import '../../../Utils/colors.dart';
import '../../../Widgets/app_text.dart';
import '../../../Widgets/custom_text_field.dart';
import '../../../Widgets/primary_button.dart';
import '../Forget_password/forget_pass_screen.dart';
import '../../../Controllers/Auth/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 900;
                final card = Container(
                  padding: EdgeInsets.all(32.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.black12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Padding(
                                padding: EdgeInsets.all(16.w),
                                child: AspectRatio(
                                  aspectRatio: 4 / 3,
                                  child: Image.asset(
                                    AppImages.login_image,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 32.w),
                            Expanded(flex: 4, child: _LoginForm()),
                          ],
                        )
                      : Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(bottom: 24.h),
                              child: Image.asset(
                                AppImages.app_logo,
                                height: 64.h,
                              ),
                            ),
                            Image.asset(AppImages.login_image, height: 220.h),
                            SizedBox(height: 24.h),
                            _LoginForm(),
                          ],
                        ),
                );
                return card;
              },
            ),
          ),
        ),
      ),
      backgroundColor: AppColors.white100,
    );
  }
}

class _LoginForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.put(LoginController());
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 460.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 48.h,
                width: 48.h,
                child: Image.asset(AppImages.app_logo, fit: BoxFit.contain),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          AppText(
            'Login',
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
          SizedBox(height: 6.h),
          AppText(
            'Login to access your account',
            fontSize: 14.sp,
            color: Colors.black54,
          ),
          SizedBox(height: 20.h),
          AppText('Email', fontSize: 14.sp, fontWeight: FontWeight.w600),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter your email',
            controller: c.emailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: const Icon(Icons.email_outlined),
          ),
          SizedBox(height: 16.h),
          AppText('Password', fontSize: 14.sp, fontWeight: FontWeight.w600),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter your password',
            controller: c.passwordController,
            isPassword: true,
            prefixIcon: const Icon(Icons.lock_outline),
          ),
          SizedBox(height: 8.h),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Get.to(() => const ForgetPassScreen());
              },
              child: AppText(
                'Forget Password?',
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.red100,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(label: "Sign in",onPressed: (){
            Get.toNamed(Routes.adminDashboard);
          },)
        ],
      ),
    );
  }
}
