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
              Obx(() => CustomButton(
                text: 'Verify & Continue',
                onPressed: controller.verifyOTP,
                isLoading: controller.isLoading.value,
                backgroundImage: controller.isTyping.value ? AppAssets.mainButton : null,
                gradientColors: controller.isTyping.value ? null : const [
                  Color(0xFF86A8C4),
                  Color(0xFFA1D1D2),
                ],
              )),
              
              SizedBox(height: 30.h),
              
              // Resend Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Resend code in ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF8391A1),
                      fontSize: 16.sp,
                    ),
                  ),
                  Text(
                    '52s',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF2FA6A8),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
