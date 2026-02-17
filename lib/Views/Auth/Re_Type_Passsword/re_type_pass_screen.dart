import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Utils/images.dart';
import '../../../Utils/colors.dart';
import '../../../Widgets/app_text.dart';
import '../../../Widgets/custom_text_field.dart';
import '../../../Widgets/primary_button.dart';
import '../../../Controllers/Auth/re_type_controller.dart';

class ReTypePassScreen extends StatelessWidget {
  const ReTypePassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ReTypeController());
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
                                    AppImages.re_type_image,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 32.w),
                            Expanded(flex: 4, child: _Form(controller: c)),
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
                            Image.asset(AppImages.re_type_image, height: 220.h),
                            SizedBox(height: 24.h),
                            _Form(controller: c),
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

class _Form extends StatelessWidget {
  final ReTypeController controller;
  const _Form({required this.controller});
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
                child: Image.asset(AppImages.app_logo, fit: BoxFit.contain),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          AppText('Password', fontSize: 14.sp, fontWeight: FontWeight.w600),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter your password',
            controller: controller.passController,
            isPassword: true,
            prefixIcon: const Icon(Icons.lock_outline),
            onChanged: (value) {},
          ),
          SizedBox(height: 16.h),
          AppText(
            'Re-Type Passsword',
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter your password',
            controller: controller.confirmController,
            isPassword: true,
            prefixIcon: const Icon(Icons.lock_outline),
            onChanged: (value) {},
          ),
          SizedBox(height: 12.h),
          PrimaryButton(label: "Update", onPressed: () {}),
        ],
      ),
    );
  }
}
