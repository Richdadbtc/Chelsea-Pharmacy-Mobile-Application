import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/prescription_controller.dart';

class PrescriptionScreen extends GetView<PrescriptionController> {
  const PrescriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        leading: const CustomBackButton(),
        title: Text(
          'Upload Prescription',
          style: TextStyle(
            color: Colors.black,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose Prescription Source',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: _buildSourceCard('NHS', Icons.health_and_safety_outlined),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: _buildSourceCard('RX', Icons.medical_services_outlined),
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h),
                    Obx(() {
                      if (controller.selectedSource.value == 'NHS') {
                        return _buildNHSFlow();
                      } else if (controller.selectedSource.value == 'RX') {
                        return _buildRXFlow();
                      }
                      return const SizedBox.shrink();
                    }),
                  ],
                ),
              ),
            ),
            Obx(() => controller.selectedSource.value.isNotEmpty
                ? Padding(
                    padding: EdgeInsets.all(24.w),
                    child: CustomButton(
                      text: 'Submit and Save',
                      onPressed: controller.submitPrescription,
                      isLoading: controller.isLoading.value,
                      gradientColors: const [
                        Color(0xFF2B578E),
                        AppColors.primary,
                      ],
                    ),
                  )
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }

  Widget _buildSourceCard(String source, IconData icon) {
    return Obx(() {
      final isSelected = controller.selectedSource.value == source;
      return InkWell(
        onTap: () => controller.setSource(source),
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey.shade200,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 32.sp,
                color: isSelected ? Colors.white : AppColors.primary,
              ),
              SizedBox(height: 12.h),
              Text(
                source,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildNHSFlow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload NHS Document',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 16.h),
        _buildUploadArea(),
      ],
    );
  }

  Widget _buildRXFlow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Enter RX Code',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: TextField(
            controller: controller.rxCodeController,
            decoration: InputDecoration(
              hintText: 'Enter your prescription code',
              hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 16.h),
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Center(
          child: Text(
            'OR',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Upload RX Document',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 16.h),
        _buildUploadArea(),
      ],
    );
  }

  Widget _buildUploadArea() {
    return Obx(() {
      final fileName = controller.uploadedFileName.value;
      final isUploading = controller.isUploading.value;

      return InkWell(
        onTap: isUploading ? null : controller.simulateUpload,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(32.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
              width: 2,
              style: BorderStyle.solid,
            ),
          ),
          child: Column(
            children: [
              if (isUploading)
                const CircularProgressIndicator(color: AppColors.primary)
              else if (fileName != null) ...[
                Icon(Icons.description_outlined, size: 48.sp, color: AppColors.primary),
                SizedBox(height: 16.h),
                Text(
                  fileName,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Click to change file',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ] else ...[
                Icon(Icons.cloud_upload_outlined, size: 48.sp, color: AppColors.primary),
                SizedBox(height: 16.h),
                Text(
                  'Tap to upload prescription',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Supported formats: PDF, JPG, PNG',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}
