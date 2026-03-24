import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/booking_controller.dart';

class ServiceDetailScreen extends GetView<BookingController> {
  const ServiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = controller.selectedService.value;
    if (service == null) {
      return const Scaffold(body: Center(child: Text('No service selected')));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(service),
                  _buildServiceInfo(service),
                  _buildSection('About This Service', service['about']),
                  _buildSection('Who Is This For?', service['whoIsThisFor']),
                  _buildImportantNotes(service['importantNotes']),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildHeader(Map<String, dynamic> service) {
    return Stack(
      children: [
        Image.asset(
          service['image'],
          height: 300.h,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          top: 50.h,
          left: 8.w,
          child: const CustomBackButton(),
        ),
      ],
    );
  }

  Widget _buildServiceInfo(Map<String, dynamic> service) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 24.h),
      transform: Matrix4.translationValues(0, -30.h, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                service['category']?.toString().toUpperCase() ?? '',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade400,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                service['price'].toString(),
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2FA6A8),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            service['title'] ?? '',
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Icon(Icons.access_time, color: Colors.grey.shade400, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                service['duration'] ?? '',
                style: TextStyle(
                  fontSize: 15.sp,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 24.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  service['consultationType'] == 'Both' 
                      ? 'Online & In-person' 
                      : (service['consultationType'] ?? 'Online'),
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String? content) {
    if (content == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      margin: EdgeInsets.only(bottom: 12.h),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: TextStyle(
              fontSize: 15.sp,
              color: Colors.grey.shade500,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImportantNotes(String? content) {
    if (content == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: const BoxDecoration(
        color: Color(0xFFE7F6F6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Important Notes',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: TextStyle(
              fontSize: 15.sp,
              color: Colors.grey.shade600,
              height: 1.6,
            ),
          ),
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
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: CustomButton(
          text: 'Book a Service',
          onPressed: controller.startBooking,
          backgroundImage: 'assets/icons/main_button.png',
        ),
      ),
    );
  }
}
