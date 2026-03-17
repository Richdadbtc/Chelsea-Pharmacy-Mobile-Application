import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/booking_controller.dart';
import '../../../routes/app_routes.dart';

class BookingConfirmationScreen extends GetView<BookingController> {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 120,
                color: AppColors.success,
              ),
              SizedBox(height: 32.h),
              Text(
                'Booking Confirmed!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: 16.h),
              Text(
                'Your consultation has been successfully booked. You will receive a confirmation email shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: AppColors.secondary, height: 1.5),
              ),
              SizedBox(height: 48.h),
              CustomButton(
                text: 'Go to My Bookings',
                onPressed: () => Get.offAllNamed(AppRoutes.services),
              ),
              SizedBox(height: 16.h),
              TextButton(
                onPressed: () => Get.offAllNamed(AppRoutes.services),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
