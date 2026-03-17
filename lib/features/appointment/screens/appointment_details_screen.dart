import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/appointment_controller.dart';

class AppointmentDetailsScreen extends GetView<AppointmentController> {
  const AppointmentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const CustomBackButton(),
        title: Text(
          'Appointment Details',
          style: TextStyle(
            color: const Color(0xFF1E232C),
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailsCard(),
            SizedBox(height: 24.h),
            _buildPharmacistNote(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoItem('Service', 'Blood Pressure Check'),
          SizedBox(height: 20.h),
          _buildInfoItem('Date', 'Wednesday, 18 February 2026'),
          SizedBox(height: 20.h),
          _buildInfoItem('Time', '9:30 AM (30 min)'),
          SizedBox(height: 20.h),
          _buildInfoItem('Pharmacist', 'Dr. James Wilson'),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E232C),
          ),
        ),
      ],
    );
  }

  Widget _buildPharmacistNote() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFE7F6F6),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFF2FA6A8).withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Note from pharmacist:',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2FA6A8),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'Patient reports mild drowsiness from antihistamine. Advised to take medication before bed. Continue current prescription for 30 days. Follow up if symptoms persist.\n\n'
            'Patient presents with mild contact dermatitis on the left forearm. Prescribed OTC hydrocortisone 1% cream, twice daily for 7 days. Follow-up if no improvement.',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF1E232C),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
