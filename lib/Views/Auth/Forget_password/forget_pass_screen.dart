import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Utils/images.dart';
import '../../../Utils/colors.dart';
import '../../../Widgets/app_text.dart';
import '../../../Widgets/custom_text_field.dart';
import '../../../Widgets/primary_button.dart';
import '../Otp/otp_screen.dart';

class ForgetPassScreen extends StatelessWidget {
  const ForgetPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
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
                                    AppImages.forget_image,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) =>
                                        const Icon(Icons.image_not_supported),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 32.w),
                            Expanded(
                              flex: 4,
                              child: ConstrainedBox(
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
                                          child: Image.asset(
                                            AppImages.app_logo,
                                            fit: BoxFit.contain,
                                            errorBuilder: (_, __, ___) =>
                                                const Icon(Icons.image),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20.h),
                                    AppText(
                                      'Email',
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(height: 8.h),
                                    CustomTextField(
                                      hintText: 'Enter your email',
                                      controller: emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      prefixIcon: const Icon(
                                        Icons.email_outlined,
                                      ),
                                    ),
                                    SizedBox(height: 16.h),
                                    PrimaryButton(
                                      label: 'Send OTP',
                                      onPressed: () {
                                        Get.to(() => const OtpScreen());
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(bottom: 24.h),
                              child: Image.asset(
                                AppImages.app_logo,
                                height: 64.h,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.image),
                              ),
                            ),
                            Image.asset(
                              AppImages.forget_image,
                              height: 220.h,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.image_not_supported),
                            ),
                            SizedBox(height: 24.h),
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 460.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    'Email',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 8.h),
                                  CustomTextField(
                                    hintText: 'Enter your email',
                                    controller: emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    prefixIcon: const Icon(
                                      Icons.email_outlined,
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  PrimaryButton(
                                    label: 'Send OTP',
                                    onPressed: () {
                                      Get.to(() => const OtpScreen());
                                    },
                                  ),
                                ],
                              ),
                            ),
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
