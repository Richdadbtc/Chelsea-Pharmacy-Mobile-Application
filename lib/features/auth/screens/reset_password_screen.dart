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
      appBar: AppBar(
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
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Create New Password',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Obx(() => CustomTextField(
                controller: controller.newPasswordController,
                label: 'New Password',
                hint: 'Enter new password',
                isPassword: !controller.showNewPassword.value,
                prefixIcon: Icons.lock_outline,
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
                onChanged: (_) => controller.updateTypingStatus(),
              )),
              SizedBox(height: 20.h),
              Obx(() => CustomTextField(
                controller: controller.confirmPasswordController,
                label: 'Confirm Password',
                hint: 'Confirm your password',
                isPassword: !controller.showConfirmPassword.value,
                prefixIcon: Icons.lock_outline,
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
                onChanged: (_) => controller.updateTypingStatus(),
              )),
              SizedBox(height: 120.h),
              Obx(() {
                final isLoading = controller.isLoading.value;
                final isTyping = controller.isTyping.value;
                return CustomButton(
                  text: 'Reset Password',
                  onPressed: () => Get.toNamed(AppRoutes.passwordChanged),
                  isLoading: isLoading,
                  backgroundImage: isTyping ? AppAssets.mainButton : null,
                  gradientColors: isTyping ? null : [
                    const Color(0xFF2B578E).withOpacity(0.4),
                    const Color(0xFF2FA6A8).withOpacity(0.4),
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
