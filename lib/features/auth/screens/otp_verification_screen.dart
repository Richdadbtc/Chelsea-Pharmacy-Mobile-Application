import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/auth_controller.dart';

class OTPVerificationScreen extends GetView<AuthController> {
  const OTPVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 20.sp),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Verify Email',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.black,
            fontSize: 20.sp,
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
              SizedBox(height: 40.h),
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
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 30.h),
              
              Text(
                'We sent a 6-digit code to te***@gmail.com',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 40.h),
              
              // Verification Code Field
              CustomTextField(
                label: 'Verification Code',
                hint: 'Enter 6-digit code',
                keyboardType: TextInputType.number,
                // In a real app, we would use a specialized OTP input widget
              ),
              
              SizedBox(height: 100.h),
              
              // Verify & Continue Button
              CustomButton(
                text: 'Verify & Continue',
                onPressed: controller.verifyOTP,
                gradientColors: const [
                  Color(0xFF86A8C4),
                  Color(0xFFA1D1D2),
                ],
              ),
              
              SizedBox(height: 24.h),
              
              // Resend Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Resend code in ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                      fontSize: 14.sp,
                    ),
                  ),
                  Text(
                    '52s',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF2FA6A8),
                      fontSize: 14.sp,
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
