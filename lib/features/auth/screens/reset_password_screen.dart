import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/auth_controller.dart';
import '../../../routes/app_routes.dart';

class ResetPasswordScreen extends GetView<AuthController> {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Change Password',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24.sp,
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
              SizedBox(height: 16.h),
              Text(
                'Chelsea Pharmacy',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 32.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  'Create a new password for your account.\nMake sure it\'s at least 8 characters',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[500],
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 48.h),
              Obx(() => CustomTextField(
                controller: controller.newPasswordController,
                label: 'New Password',
                hint: 'Enter your password',
                prefixIcon: Icons.lock_outline,
                isPassword: !controller.showNewPassword.value,
                onChanged: (_) => controller.isTyping.refresh(),
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.showNewPassword.value 
                        ? Icons.visibility_outlined 
                        : Icons.visibility_off_outlined,
                    color: Colors.grey[400],
                    size: 20.sp,
                  ),
                  onPressed: () => controller.showNewPassword.toggle(),
                ),
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              )),
              SizedBox(height: 24.h),
              Obx(() => CustomTextField(
                controller: controller.confirmPasswordController,
                label: 'Confirm Password',
                hint: 'Confirm new password',
                prefixIcon: Icons.lock_outline,
                isPassword: !controller.showConfirmPassword.value,
                onChanged: (_) => controller.isTyping.refresh(),
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.showConfirmPassword.value 
                        ? Icons.visibility_outlined 
                        : Icons.visibility_off_outlined,
                    color: Colors.grey[400],
                    size: 20.sp,
                  ),
                  onPressed: () => controller.showConfirmPassword.toggle(),
                ),
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              )),
              SizedBox(height: 120.h),
              Obx(() {
                final isLoading = controller.isLoading.value;
                return CustomButton(
                  text: 'Reset Password',
                  onPressed: () => Get.toNamed(AppRoutes.passwordChanged),
                  isLoading: isLoading,
                  gradientColors: [
                    const Color(0xFF2B578E).withValues(alpha: 0.4),
                    const Color(0xFF2FA6A8).withValues(alpha: 0.4),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
