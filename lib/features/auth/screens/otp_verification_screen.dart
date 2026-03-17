import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/auth_controller.dart';

class OTPVerificationScreen extends GetView<AuthController> {
  const OTPVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false, // Match UI exactly (no back button shown)
        title: Text(
          'Verify Email',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: const Color(0xFF1E232C),
            fontSize: 26.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30.h),
              // Logo
              Image.asset(
                AppAssets.logo,
                height: 100.h,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 10.h),
              Text(
                'Chelsea Pharmacy',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 30.h),
              
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  'We sent a 6-digit code to te***@gmail.com',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xFF8391A1),
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              
              // Verification Code Field
              CustomTextField(
                controller: controller.otpController,
                label: 'Verification Code',
                hint: 'Enter 6-digit code',
                keyboardType: TextInputType.number,
                fillColor: Colors.white,
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
                onChanged: (_) => controller.isTyping.refresh(),
              ),
              
              SizedBox(height: 140.h),
              
              // Verify & Continue Button
              Obx(() {
                final isEnabled = controller.otpController.text.isNotEmpty;
                return CustomButton(
                  text: 'Verify & Continue',
                  onPressed: isEnabled ? controller.verifyOTP : () {},
                  isLoading: controller.isLoading.value,
                  backgroundImage: isEnabled ? AppAssets.mainButton : null,
                  backgroundColor: isEnabled ? null : Colors.grey.shade400,
                  gradientColors: isEnabled ? null : null, // No gradient when disabled
                );
              }),
              
              SizedBox(height: 30.h),
              
              // Resend Timer
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Resend code in ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF8391A1),
                      fontSize: 16.sp,
                    ),
                  ),
                  InkWell(
                    onTap: controller.countdown.value == 0 ? controller.resendCode : null,
                    child: Text(
                      controller.countdown.value > 0 
                          ? '${controller.countdown.value}s' 
                          : 'Resend',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: controller.countdown.value == 0 
                            ? const Color(0xFF2FA6A8) 
                            : const Color(0xFF2FA6A8).withOpacity(0.5),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}
