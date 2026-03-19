import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/auth_controller.dart';
import '../../../core/utils/ui_utils.dart';

class SignupScreen extends GetView<AuthController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Create Account',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  // Logo
                  SvgPicture.asset(
                    AppAssets.logo,
                    height: 100.h,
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
                  SizedBox(height: 30.h),
                  
                  // First Name & Last Name
                  CustomTextField(
                    controller: controller.firstNameController,
                    label: 'First Name',
                    hint: 'Enter first name',
                    prefixIcon: Icons.person_outline,
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  SizedBox(height: 20.h),
                  CustomTextField(
                    controller: controller.lastNameController,
                    label: 'Last Name',
                    hint: 'Enter last name',
                    prefixIcon: Icons.person_outline,
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  SizedBox(height: 20.h),
                  
                  // Email Field
                  CustomTextField(
                    controller: controller.emailController,
                    label: 'Email Address',
                    hint: 'you@example.com',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  SizedBox(height: 20.h),
                  
                  // Phone Field
                  CustomTextField(
                    controller: controller.phoneController,
                    label: 'Phone',
                    hint: '+44 5858 895 5',
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_outlined,
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  SizedBox(height: 20.h),

                  // Date of Birth
                  CustomTextField(
                    controller: controller.dobController,
                    label: 'Date of Birth',
                    hint: 'DD/MM/YYYY',
                    prefixIcon: Icons.calendar_today_outlined,
                    readOnly: true,
                    onTap: () => controller.selectDateOfBirth(context),
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  SizedBox(height: 20.h),
                  
                  // Password Field
                  CustomTextField(
                    controller: controller.passwordController,
                    label: 'Password',
                    hint: 'Enter your password',
                    isPassword: true,
                    prefixIcon: Icons.lock_outline,
                    suffixIcon: Icon(Icons.visibility_outlined, color: Colors.grey, size: 20.sp),
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  
                  SizedBox(height: 16.h),
                  
                  // Terms & Conditions
                  Obx(() => Row(
                    children: [
                      SizedBox(
                        height: 24.w,
                        width: 24.w,
                        child: Checkbox(
                          value: controller.isTermsAccepted.value,
                          onChanged: (value) => controller.isTermsAccepted.value = value!,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                          activeColor: AppColors.primary,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: 'I agree to the ',
                            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                            children: [
                              TextSpan(
                                text: 'Terms of Service',
                                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                              ),
                              const TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )),
                  
                  SizedBox(height: 30.h),
                  
                  // Sign Up Button
                  Obx(() {
                    final isLoading = controller.isLoading.value;
                    final isTyping = controller.isTyping.value;
                    return CustomButton(
                      text: 'Create Account',
                      onPressed: controller.signup,
                      backgroundImage: isTyping ? AppAssets.mainButton : null,
                      gradientColors: isTyping ? null : [
                        const Color(0xFF2B578E).withOpacity(0.4),
                        AppColors.primary.withOpacity(0.4),
                      ],
                    );
                  }),
                  
                  SizedBox(height: 24.h),
                  
                  // Footer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: TextStyle(fontSize: 14.sp, color: Colors.black),
                      ),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Text(
                         'Sign In',
                         style: TextStyle(
                           fontSize: 14.sp,
                           fontWeight: FontWeight.bold,
                           color: AppColors.primary,
                         ),
                       ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
            Obx(() => controller.isLoading.value ? UIUtils.loadingSpinner() : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required BuildContext context,
    required Widget icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(width: 24.w, height: 24.h, child: icon),
          SizedBox(width: 8.w),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.black,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
