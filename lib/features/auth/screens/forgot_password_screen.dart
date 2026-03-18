import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/auth_controller.dart';

class ForgotPasswordScreen extends GetView<AuthController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Forgot Password',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
              Image.asset(
                AppAssets.logo,
                height: 100.h,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.medical_services_outlined, size: 80.sp, color: AppColors.primary);
                },
              ),
              SizedBox(height: 10.h),
              Text(
                'Chelsea Pharmacy',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 32.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  'Enter your email address and we\'ll send you a verification code to reset your password.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[500],
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 48.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Email Address',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              CustomTextField(
                controller: controller.forgotEmailController,
                label: '',
                hint: 'you@example.com',
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                onChanged: (_) => controller.updateTypingStatus(),
              ),
              SizedBox(height: 120.h),
              Obx(() {
                final isLoading = controller.isLoading.value;
                final isTyping = controller.isTyping.value;
                return CustomButton(
                  text: 'Send Code',
                  onPressed: controller.forgotPassword,
                  isLoading: isLoading,
                  backgroundImage: isTyping ? AppAssets.mainButton : null,
                  gradientColors: isTyping ? null : [
                    const Color(0xFF2B578E).withOpacity(0.4),
                    const Color(0xFF2FA6A8).withOpacity(0.4),
                  ],
                );
              }),
              SizedBox(height: 20.h),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  'Back to Sign In',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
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
