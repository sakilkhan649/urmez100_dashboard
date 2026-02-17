import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import '../../../Utils/images.dart';
import '../../../Utils/colors.dart';
import '../../../Widgets/app_text.dart';
import '../../../Widgets/custom_text_field.dart';
import '../../../Widgets/primary_button.dart';
import '../Re_Type_Passsword/re_type_pass_screen.dart';
import '../../../Controllers/Auth/otp_controller.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(OtpController());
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
                                    AppImages.otp_image,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 32.w),
                            Expanded(flex: 4, child: _OtpForm(controller: c)),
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
                            Image.asset(
                              AppImages.otp_image,
                              height: 220.h,
                            ),
                            SizedBox(height: 24.h),
                            _OtpForm(controller: c),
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

class _OtpForm extends StatelessWidget {
  final OtpController controller;
  const _OtpForm({required this.controller});
  @override
  Widget build(BuildContext context) {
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
                child: Image.asset(
                  AppImages.app_logo,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          AppText('OTP', fontSize: 14.sp, fontWeight: FontWeight.w600),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter 6-digit OTP',
            controller: controller.otpController,
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 16.h),
          PrimaryButton(
            label: 'Submit',
            onPressed: () {
              Get.to(() => const ReTypePassScreen());
            },
          ),
          SizedBox(height: 8.h),
          Obx(
            () => Row(
              children: [
                AppText(
                  '00:${controller.remaining.value.toString().padLeft(2, '0')} sec',
                  fontSize: 12.sp,
                  color: Colors.black54,
                ),
                SizedBox(width: 8.w),
                TextButton(
                  onPressed: () {},
                  child: AppText(
                    'Send again!',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.red100,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
