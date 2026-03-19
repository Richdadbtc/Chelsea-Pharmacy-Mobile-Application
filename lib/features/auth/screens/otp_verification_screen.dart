import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/auth_controller.dart';
import '../../../core/utils/ui_utils.dart';

class OTPVerificationScreen extends GetView<AuthController> {
  const OTPVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Verify Code',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  SvgPicture.asset(
                    AppAssets.logo,
                    height: 100.h,
                    placeholderBuilder: (context) => Icon(Icons.medical_services_outlined, size: 80.sp, color: AppColors.primary),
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
                      'We sent a 6-digit code to te***@gmail.com',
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
                      'Verification Code',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    controller: controller.otpController,
                    label: '',
                    hint: 'Enter 6-digit code',
                    keyboardType: TextInputType.number,
                    onChanged: (_) => controller.updateTypingStatus(),
                  ),
                  SizedBox(height: 120.h),
                  Obx(() {
                    final isLoading = controller.isLoading.value;
                    final isTyping = controller.isTyping.value;
                    return CustomButton(
                      text: 'Verify Code',
                      onPressed: controller.verifyOTP,
                      backgroundImage: isTyping ? AppAssets.mainButton : null,
                      gradientColors: isTyping ? null : [
                        const Color(0xFF2B578E).withOpacity(0.4),
                        AppColors.primary.withOpacity(0.4),
                      ],
                    );
                  }),
                  SizedBox(height: 20.h),
                  Obx(() => RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.grey[600],
                      ),
                      children: [
                        const TextSpan(text: 'Resend code in '),
                        TextSpan(
                          text: '${controller.countdown.value}s',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            Obx(() => controller.isLoading.value ? UIUtils.loadingSpinner() : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
