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
        title: const Text('Reset Password'),
        leading: const CustomBackButton(),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create New Password',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: 8.h),
              Text(
                'Enter a strong new password',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.secondary,
                ),
              ),
              SizedBox(height: 48.h),
              CustomTextField(
                controller: controller.newPasswordController,
                label: 'New Password',
                hint: 'Enter new password',
                isPassword: true,
                prefixIcon: Icons.lock_outline,
                onChanged: (_) => controller.isTyping.refresh(),
              ),
              SizedBox(height: 24.h),
              CustomTextField(
                controller: controller.confirmPasswordController,
                label: 'Confirm Password',
                hint: 'Confirm new password',
                isPassword: true,
                prefixIcon: Icons.lock_outline,
                onChanged: (_) => controller.isTyping.refresh(),
              ),
              SizedBox(height: 32.h),
              Obx(() {
                final isTyping = controller.isTyping.value;
                final isLoading = controller.isLoading.value;
                return CustomButton(
                  text: 'Reset Password',
                  onPressed: () => Get.offAllNamed(AppRoutes.login),
                  isLoading: isLoading,
                  backgroundImage: isTyping ? AppAssets.mainButton : null,
                  gradientColors: isTyping ? null : const [
                    Color(0xFF86A8C4),
                    Color(0xFFA1D1D2),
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
