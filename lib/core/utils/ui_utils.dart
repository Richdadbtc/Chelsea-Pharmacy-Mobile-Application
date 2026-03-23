import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class UIUtils {
  static void showSuccess(String message) {
    Get.snackbar(
      '',
      '',
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Icon(Icons.check_circle_outline, color: const Color(0xFF2FA6A8), size: 24.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: const Color(0xFF2FA6A8),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFE7F6F6),
      margin: EdgeInsets.all(24.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      borderRadius: 24.r,
      borderWidth: 1.w,
      borderColor: const Color(0xFF2FA6A8).withValues(alpha: 0.3),
      duration: const Duration(seconds: 3),
      snackStyle: SnackStyle.FLOATING,
    );
  }

  static void showError(String message) {
    Get.snackbar(
      '',
      '',
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Icon(Icons.cancel_outlined, color: const Color(0xFFF24E4E), size: 24.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: const Color(0xFFF24E4E),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFFFEBEE),
      margin: EdgeInsets.all(24.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      borderRadius: 24.r,
      borderWidth: 1.w,
      borderColor: const Color(0xFFF24E4E).withValues(alpha: 0.3),
      duration: const Duration(seconds: 3),
      snackStyle: SnackStyle.FLOATING,
    );
  }

  static void showWarning(String message) {
    Get.snackbar(
      '',
      '',
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Icon(Icons.info_outline, color: const Color(0xFFFFA043), size: 24.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: const Color(0xFFFFA043),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFFFF9E7),
      margin: EdgeInsets.all(24.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      borderRadius: 24.r,
      borderWidth: 1.w,
      borderColor: const Color(0xFFFFA043).withValues(alpha: 0.3),
      duration: const Duration(seconds: 3),
      snackStyle: SnackStyle.FLOATING,
    );
  }

  static void showProcessing(String message) {
    Get.snackbar(
      '',
      '',
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Icon(Icons.credit_card_outlined, color: const Color(0xFF2FA6A8), size: 24.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: const Color(0xFF2FA6A8),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFE7F6F6),
      margin: EdgeInsets.all(24.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      borderRadius: 24.r,
      borderWidth: 1.w,
      borderColor: const Color(0xFF2FA6A8).withValues(alpha: 0.3),
      duration: const Duration(seconds: 3),
      snackStyle: SnackStyle.FLOATING,
    );
  }

  static Widget loadingSpinner() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
        strokeWidth: 3.w,
      ),
    );
  }
}
