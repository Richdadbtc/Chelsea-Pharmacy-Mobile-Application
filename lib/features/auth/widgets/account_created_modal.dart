import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../routes/app_routes.dart';
import '../controllers/auth_controller.dart';

class AccountCreatedModal extends StatelessWidget {
  final bool isReset;
  const AccountCreatedModal({super.key, this.isReset = false});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success Icon
            Container(
              height: 80.h,
              width: 80.w,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  height: 60.h,
                  width: 60.w,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 35.sp,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            
            // Title
            Text(
              isReset ? 'Password Updated!' : 'Account Created!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12.h),
            
            // Description
            Text(
              isReset 
                ? 'Your password has been successfully reset. Please login with your new password.'
                : 'Your account has been successfully created and verified.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
            SizedBox(height: 32.h),
            
            // Done Button
            CustomButton(
              text: isReset ? 'Go to Login' : 'Go to Dashboard',
              onPressed: () {
                if (isReset) {
                  Get.offAllNamed(AppRoutes.login);
                } else {
                  Get.find<AuthController>().goToDashboardOrPending();
                }
              },
              gradientColors: const [
                Color(0xFF2B578E),
                AppColors.primary,
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Helper function to show the modal
void showAccountCreatedModal({bool isReset = false}) {
  Get.dialog(
    AccountCreatedModal(isReset: isReset),
    barrierDismissible: false,
  );
}
