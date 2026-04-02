import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../core/utils/ui_utils.dart';
import '../controllers/prescription_controller.dart';

class PrescriptionDetailsScreen extends GetView<PrescriptionController> {
  const PrescriptionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> prescription = Get.arguments as Map<String, dynamic>;
    final String status = prescription['status'];
    final String? code = prescription['code'];
    final bool hasCode = code != null;
    final String? fileName = prescription['file'];
    final bool canViewFile = status == 'Pending' && !hasCode && fileName != null;

    Color statusBgColor;
    Color statusTextColor;

    switch (status) {
      case 'Cancelled':
        statusBgColor = const Color(0xFFFFEBEE);
        statusTextColor = const Color(0xFFF24E4E);
        break;
      case 'Approved':
        statusBgColor = const Color(0xFFE7F6F6);
        statusTextColor = AppColors.primary;
        break;
      case 'Pending':
        statusBgColor = const Color(0xFFFFF4E7);
        statusTextColor = const Color(0xFFFFA043);
        break;
      default:
        statusBgColor = Colors.grey.shade100;
        statusTextColor = Colors.grey.shade600;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const CustomBackButton(),
        title: Text(
          'Prescription Details',
          style: TextStyle(
            color: const Color(0xFF1E232C),
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  children: [
                    // Prescription Info Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Prescription Info',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          SizedBox(height: 24.h),
                          _buildDetailRow('Type', prescription['type'] ?? 'NHS'),
                          SizedBox(height: 20.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Status',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: statusBgColor,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Text(
                                  status,
                                  style: TextStyle(
                                    color: statusTextColor,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          _buildDetailRow('Date uploaded', prescription['date']),
                          SizedBox(height: 20.h),
                          _buildDetailRow('Reference', prescription['id'] == '3' ? 'RX-2024-789' : '#RX-2026-001'),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Document Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Document',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF4F6F9),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 48.w,
                                  height: 48.w,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    hasCode ? Icons.key_outlined : Icons.description_outlined,
                                    color: const Color(0xFF1E232C),
                                    size: 24.sp,
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        hasCode ? code.replaceAll('Code: ', '') : (fileName ?? 'Prescription_document.pdf'),
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xFF1E232C),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        hasCode ? 'Prescription Code' : 'Document uploaded',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (canViewFile)
                                  IconButton(
                                    onPressed: () => _showPrescriptionFilePreview(context, fileName),
                                    icon: Icon(
                                      Icons.visibility_outlined,
                                      color: AppColors.primary,
                                      size: 22.sp,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom Action Section
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (status == 'Pending') ...[
                    CustomButton(
                      text: 'Replace Prescription',
                      onPressed: () {
                        Get.back();
                        // Trigger upload flow from parent screen logic or controller
                      },
                      gradientColors: const [
                        Color(0xFF2B578E),
                        AppColors.primary,
                      ],
                    ),
                    SizedBox(height: 16.h),
                  ],
                  TextButton(
                    onPressed: () => _showDeleteConfirmationModal(context, prescription['id']),
                    child: Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: const Color(0xFFF24E4E),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.grey.shade500,
          ),
        ),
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

  void _showPrescriptionFilePreview(BuildContext context, String fileName) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72.w,
                height: 72.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F6F6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.description_outlined,
                  color: AppColors.primary,
                  size: 34.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Prescription File',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                fileName,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Text(
                  'Preview is not available in-app yet. This will be opened when document viewing is integrated.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              CustomButton(
                text: 'Close',
                onPressed: () => Get.back(),
                backgroundColor: Colors.white,
                textColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmationModal(BuildContext context, String id) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Delete Prescription',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Are you sure you want to delete this prescription?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Delete',
                onPressed: () {
                  controller.prescriptions.removeWhere((p) => p['id'] == id);
                  UIUtils.showSuccess('Prescription removed');
                  Get.back(); // Close dialog
                  Get.back(); // Back to list
                },
                backgroundColor: const Color(0xFFF24E4E),
                textColor: Colors.white,
              ),
              SizedBox(height: 16.h),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
            ],
          ),
        ),
      ),
    );
  }
}
