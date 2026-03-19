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
import '../../../routes/app_routes.dart';
import '../../../core/utils/ui_utils.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Sign In',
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
                    height: 120.h,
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
                  SizedBox(height: 40.h),
                  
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
                  
                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Get.toNamed(AppRoutes.forgotPassword),
                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  
                  // Sign In Button
                  Obx(() {
                    final isTyping = controller.isTyping.value;
                    final isLoading = controller.isLoading.value;
                    return CustomButton(
                      text: 'Sign In',
                      onPressed: controller.login,
                      backgroundImage: isTyping ? AppAssets.mainButton : null,
                      gradientColors: isTyping ? null : const [
                        Color(0xFF86A8C4),
                        Color(0xFFA1D1D2),
                      ],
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
                  
                  // Social Login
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
                        onTap: () => Get.toNamed(AppRoutes.signup),
                        child: Text(
                          'Sign Up',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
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
