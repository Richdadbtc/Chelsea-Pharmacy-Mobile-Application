import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/booking_controller.dart';

class BookingVerificationScreen extends GetView<BookingController> {
  const BookingVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = controller.selectedService.value;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const CustomBackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Book Appointment',
              style: TextStyle(
                color: const Color(0xFF1E232C),
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              service?['title'] ?? 'Service',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 70.w,
                        height: 70.w,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check, color: Colors.white, size: 40.sp),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Text(
                    'Verify Your Email',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "We'll send a verification code to your email",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 40.h),
                  CustomTextField(
                    controller: controller.bookingOtpController,
                    label: 'Verification Code',
                    hint: 'Enter 6-digit code',
                    keyboardType: TextInputType.number,
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: 24.h),
                  Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Resend code in ',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 14.sp),
                      ),
                      InkWell(
                        onTap: controller.bookingCountdown.value == 0 ? controller.resendBookingCode : null,
                        child: Text(
                          controller.bookingCountdown.value > 0 
                              ? '${controller.bookingCountdown.value}s' 
                              : 'Resend',
                          style: TextStyle(
                            color: controller.bookingCountdown.value == 0 
                                ? AppColors.primary 
                                : AppColors.primary.withValues(alpha: 0.5),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  )),
                ],
              ),
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildBottomAction() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Obx(() {
          final isEnabled = controller.isTyping.value; // Use isTyping from controller
          final isLoading = controller.isLoading.value;
          return CustomButton(
            text: 'Send Verification Code',
            onPressed: isEnabled ? controller.verifyBookingOTP : () {},
            isLoading: isLoading,
            backgroundImage: isEnabled ? AppAssets.mainButton : null,
            backgroundColor: isEnabled ? null : Colors.grey.shade400,
          );
        }),
      ),
    );
  }
}
