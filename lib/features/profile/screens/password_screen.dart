import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/constants/app_assets.dart';

class PasswordScreen extends GetView<ProfileController> {
  const PasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Password',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => CustomTextField(
                      controller: controller.currentPasswordController,
                      label: 'Current Password',
                      hint: 'Enter current password',
                      prefixIcon: Icons.lock_outline,
                      isPassword: !controller.showCurrentPassword.value,
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.showCurrentPassword.value 
                              ? Icons.visibility_outlined 
                              : Icons.visibility_off_outlined,
                          color: Colors.grey[400],
                          size: 20.sp,
                        ),
                        onPressed: () => controller.showCurrentPassword.toggle(),
                      ),
                      onChanged: (_) => controller.isPasswordTyping.refresh(),
                    )),
                    SizedBox(height: 20.h),
                    Obx(() => CustomTextField(
                      controller: controller.newPasswordController,
                      label: 'New Password',
                      hint: 'Enter new password',
                      prefixIcon: Icons.lock_outline,
                      isPassword: !controller.showNewPassword.value,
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
                      onChanged: (_) => controller.isPasswordTyping.refresh(),
                    )),
                    SizedBox(height: 20.h),
                    Obx(() => CustomTextField(
                      controller: controller.confirmPasswordController,
                      label: 'Confirm New Password',
                      hint: 'Confirm new password',
                      prefixIcon: Icons.lock_outline,
                      isPassword: !controller.showConfirmPassword.value,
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
                      onChanged: (_) => controller.isPasswordTyping.refresh(),
                    )),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Obx(() {
                final isTyping = controller.isPasswordTyping.value;
                return CustomButton(
                  text: 'Update Password',
                  onPressed: () {
                    Get.back();
                  },
                  backgroundImage: isTyping ? AppAssets.mainButton : null,
                  gradientColors: isTyping ? null : [
                    const Color(0xFF2B578E).withOpacity(0.4),
                    const Color(0xFF2FA6A8).withOpacity(0.4),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
