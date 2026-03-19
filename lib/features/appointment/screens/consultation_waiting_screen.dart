import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/appointment_controller.dart';

class ConsultationWaitingScreen extends GetView<AppointmentController> {
  const ConsultationWaitingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Dark navy background
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 60.h),
              // Doctor Avatar
              Center(
                child: Container(
                  width: 160.w,
                  height: 160.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF2FA6A8),
                      width: 4.w,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      'https://images.unsplash.com/photo-1594824476967-48c8b964273f?q=80&w=200&auto=format&fit=crop', // Placeholder doctor image
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey.shade800,
                        child: Icon(Icons.person, color: Colors.white, size: 80.sp),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 32.h),
              // Doctor Name & Specialty
              Text(
                'Dr. Sarah Michel',
                style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'General Practitioner',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey.shade400,
                ),
              ),
              SizedBox(height: 60.h),
              // Waiting Message
              Text(
                "You're a little early!",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Your appointment starts in',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey.shade400,
                ),
              ),
              SizedBox(height: 32.h),
              // Countdown Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTimeBox('2', 'day'),
                  SizedBox(width: 12.w),
                  _buildTimeBox('22', 'hrs'),
                  SizedBox(width: 12.w),
                  _buildTimeBox('58', 'mins'),
                ],
              ),
              SizedBox(height: 40.h),
              // Appointment Info Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B), // Slightly lighter navy
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Appointment',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'General Health Consultation',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '2026-02-12 at 10:30 AM',
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),
              // Go Back Button
              CustomButton(
                text: 'Go back',
                onPressed: () => Get.back(),
                backgroundColor: const Color(0xFF1E293B),
                textColor: Colors.white,
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeBox(String value, String label) {
    return Container(
      width: 75.w,
      height: 85.h,
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2FA6A8),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}
