import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/auth_controller.dart';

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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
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
              
              // First Name & Last Name
              CustomTextField(
                controller: controller.firstNameController,
                label: 'First Name',
                hint: 'Enter first name',
                prefixIcon: Icons.person_outline,
                onChanged: (_) => controller.isTyping.refresh(),
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: controller.lastNameController,
                label: 'Last Name',
                hint: 'Enter last name',
                prefixIcon: Icons.person_outline,
                onChanged: (_) => controller.isTyping.refresh(),
              ),
              SizedBox(height: 20.h),
              
              // Email Field
              CustomTextField(
                controller: controller.emailController,
                label: 'Email Address',
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
                onChanged: (_) => controller.isTyping.refresh(),
              ),
              SizedBox(height: 20.h),
              
              // Phone Field
              CustomTextField(
                controller: controller.phoneController,
                label: 'Phone',
                hint: '+44 5858 895 5',
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_outlined,
                onChanged: (_) => controller.isTyping.refresh(),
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
                onChanged: (_) => controller.isTyping.refresh(),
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
                onChanged: (_) => controller.isTyping.refresh(),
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
                      onChanged: (val) => controller.isTermsAccepted.value = val ?? false,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                      activeColor: const Color(0xFF2FA6A8),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: TextStyle(color: Colors.black54, fontSize: 12.sp),
                        children: [
                          const TextSpan(text: 'I agree to the '),
                          TextSpan(
                            text: 'Terms of Service',
                            style: TextStyle(color: const Color(0xFF2FA6A8), fontWeight: FontWeight.w600),
                          ),
                          const TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: const Color(0xFF2FA6A8), fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
              
              SizedBox(height: 30.h),
              
              // Create Account Button
              Obx(() {
                final isEnabled = controller.isTermsAccepted.value;
                final isTyping = controller.isTyping.value;
                final isLoading = controller.isLoading.value;
                return CustomButton(
                  text: 'Create Account',
                  onPressed: controller.signup,
                  isLoading: isLoading,
                  backgroundImage: isTyping && isEnabled ? AppAssets.mainButton : null,
                  backgroundColor: isEnabled ? null : Colors.grey.shade400,
                  gradientColors: isEnabled && !isTyping ? const [
                    Color(0xFF86A8C4),
                    Color(0xFFA1D1D2),
                  ] : null,
                );
              }),
              
              SizedBox(height: 30.h),
              
              // Divider
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Text(
                      'or continue with',
                      style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              
              SizedBox(height: 30.h),
              
              // Social Signup
              Row(
                children: [
                  Expanded(
                    child: _buildSocialButton(
                      context: context,
                      icon: const Icon(IonIcons.logo_google, color: Colors.red),
                      label: 'Google',
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildSocialButton(
                      context: context,
                      icon: const Icon(IonIcons.logo_apple, color: Colors.black),
                      label: 'Apple',
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 40.h),
              
              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                      fontSize: 14.sp,
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.back(),
                    child: Text(
                      'Sign In',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF2FA6A8),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
            ],
          ),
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
