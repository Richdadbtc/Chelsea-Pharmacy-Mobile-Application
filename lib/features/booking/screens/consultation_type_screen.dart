import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/booking_controller.dart';

class ConsultationTypeScreen extends GetView<BookingController> {
  const ConsultationTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consultation Type'),
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose how you want to consult',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            SizedBox(height: 32.h),
            _buildTypeCard(
              title: 'In-Person Visit',
              description: 'Visit our pharmacy and consult with our pharmacist.',
              icon: Icons.store_outlined,
              type: 'in-person',
            ),
            SizedBox(height: 16.h),
            _buildTypeCard(
              title: 'Video Consultation',
              description: 'Consult with our pharmacist via a secure video call.',
              icon: Icons.videocam_outlined,
              type: 'video',
            ),
            SizedBox(height: 16.h),
            _buildTypeCard(
              title: 'Phone Consultation',
              description: 'Consult with our pharmacist over a phone call.',
              icon: Icons.phone_outlined,
              type: 'phone',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeCard({
    required String title,
    required String description,
    required IconData icon,
    required String type,
  }) {
    return Obx(() {
      final isSelected = controller.selectedConsultationType.value == type;
      return Card(
        elevation: isSelected ? 4 : 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: ListTile(
          onTap: () => controller.selectConsultationType(type),
          contentPadding: EdgeInsets.all(16.w),
          leading: Icon(icon, color: AppColors.primary, size: 32.sp),
          title: Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
          subtitle: Text(description, style: TextStyle(fontSize: 14.sp, color: AppColors.secondary)),
          trailing: isSelected
              ? const Icon(Icons.check_circle, color: AppColors.primary)
              : const Icon(Icons.circle_outlined, color: AppColors.grey),
        ),
      );
    });
  }
}
