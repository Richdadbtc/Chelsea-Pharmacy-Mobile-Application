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
    final Map<String, dynamic> appointment = Get.arguments ?? {};
    
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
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
            _buildDetailsCard(appointment),
            SizedBox(height: 24.h),
            _buildPharmacistNote(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard(Map<String, dynamic> appointment) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoItem('Service', appointment['title'] ?? 'Prescription Consultation'),
          SizedBox(height: 16.h),
          _buildInfoItem('Date', appointment['date'] ?? 'No Date'),
          SizedBox(height: 16.h),
          _buildInfoItem('Time', appointment['time'] ?? 'No Time'),
          SizedBox(height: 16.h),
          _buildInfoItem('Pharmacist', appointment['doctorName'] ?? 'Pharmacist'),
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
            color: const Color(0xFF9CA3AF),
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E232C),
          ),
        ),
      ],
    );
  }

  Widget _buildPharmacistNote() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: const Color(0xFFE7F6F6),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFF279F99).withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Note from pharmacist:',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF279F99),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Patient reports mild drowsiness from antihistamine. Advised to take medication before bed. Continue current prescription for 30 days. Follow up if symptoms persist.\n\n'
            'Patient presents with mild contact dermatitis on the left forearm. Prescribed OTC hydrocortisone 1% cream, twice daily for 7 days. Follow-up if no improvement.',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF1E232C),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
