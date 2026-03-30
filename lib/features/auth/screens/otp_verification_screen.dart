import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/auth_controller.dart';
import '../../../core/utils/ui_utils.dart';

class OTPVerificationScreen extends GetView<AuthController> {
  const OTPVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Verify Code',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  Image.asset(
                      'assets/images/auth_logo.png',
                      width: 220.w,
                    ),
                    SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'We sent a 4-digit code to ${controller.emailController.text}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[500],
                        height: 1.5,
                      ),
                    ),
                  ),
                  SizedBox(height: 48.h),
                  CustomTextField(
                    controller: controller.otpController,
                    label: 'Verification Code',
                    hint: 'Enter 4-digit code',
                    keyboardType: TextInputType.number,
                    autoFocus: true,
                    onChanged: (_) => controller.updateTypingStatus(),
                    labelStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 120.h),
                  Obx(() {
                    final isLoading = controller.isLoading.value;
                    final isReady = controller.isOtpReady.value;
                    return CustomButton(
                      text: 'Verify Code',
                      onPressed: controller.verifyOTP,
                      isActive: isReady,
                      isLoading: isLoading,
                    );
                  }),
                  SizedBox(height: 20.h),
                  Obx(() {
                    final canResend = controller.countdown.value == 0;
                    final isLoading = controller.isLoading.value;
                    return GestureDetector(
                      onTap: (canResend && !isLoading) ? controller.resendCode : null,
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.grey[600],
                          ),
                          children: [
                            TextSpan(
                              text: canResend ? 'Resend Code' : 'Resend code in ',
                              style: TextStyle(
                                color: canResend ? AppColors.primary : Colors.grey[600],
                                fontWeight: canResend ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                            if (!canResend)
                              TextSpan(
                                text: '${controller.countdown.value}s',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Obx(() => controller.isLoading.value ? UIUtils.loadingSpinner() : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
