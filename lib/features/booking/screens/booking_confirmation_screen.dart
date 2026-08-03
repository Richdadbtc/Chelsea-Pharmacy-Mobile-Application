import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../core/utils/ui_utils.dart';
import '../controllers/booking_controller.dart';
import '../../../routes/app_routes.dart';

class BookingConfirmationScreen extends GetView<BookingController> {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  SizedBox(height: 60.h),
                  // Success Icon
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 70.w,
                        height: 70.w,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check, color: Colors.white, size: 40.sp),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  // Title
                  Text(
                    'Booking Confirmed!',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  // Message
                  Text(
                    'Your appointment has been successfully booked. Please check your email for details, alternatively contact us if you have any questions.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 40.h),
                  // Details Card
                  _buildDetailsCard(context),
                ],
              ),
            ),
          ),
          // Bottom Actions
          _buildBottomActions(),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(BuildContext context) {
    final isInPerson = controller.selectedConsultationType.value == 'In-Person';
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // QR Code Section (Only for In-Person)
          if (isInPerson) ...[
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade200,
                  width: 1,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  Obx(() {
                    final code = controller.bookingReferenceCode.value;
                    if (code.isEmpty) {
                      return Icon(
                        Icons.qr_code_2_rounded,
                        size: 120.sp,
                        color: AppColors.primary,
                      );
                    }
                    return QrImageView(
                      data: controller.qrCodeData,
                      size: 140.sp,
                      backgroundColor: Colors.white,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: AppColors.primary,
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: AppColors.primary,
                      ),
                    );
                  }),
                  SizedBox(height: 8.h),
                  Text(
                    'Scan at reception',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
          ],
          // Booking Code Section
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              children: [
                Text(
                  'Your Appointment Booking Code',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 8.h),
                Obx(() {
                  final code = controller.bookingReferenceCode.value;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        code.isEmpty ? '—' : code,
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      if (code.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: code));
                            UIUtils.showSuccess('Booking code copied to clipboard');
                          },
                          child: Icon(Icons.copy_rounded, size: 20.sp, color: Colors.grey),
                        ),
                    ],
                  );
                }),
                SizedBox(height: 4.h),
                Text(
                  isInPerson ? 'Tap to copy - Present at pharmacy' : 'Tap to copy - Use this for reference',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          // Service Details
          _buildDetailItem('Service', controller.selectedService.value?['title'] ?? '', alignLeft: true, maxLines: 2),
          _buildDetailItem('Pharmacy', 'Chelsea', alignLeft: true),
          _buildDetailItem(
            'Date & Time',
            '${DateFormat('MMM dd, yyyy').format(controller.selectedDate.value ?? DateTime.now())} at ${controller.selectedTime.value} GMT',
            alignLeft: true,
          ),
          _buildDetailItem('Appointment Type', controller.selectedConsultationType.value, alignLeft: true),
          SizedBox(height: 16.h),
          const Divider(),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey,
                ),
              ),
              Text(
                _formatTotal(),
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTotal() {
    final service = controller.selectedService.value;
    final dynamic price = service?['price'];
    if (price is num) {
      return price <= 0 ? 'Free' : '£${price.toStringAsFixed(2)}';
    }
    if (price is String) {
      final lower = price.toLowerCase().trim();
      if (lower == 'free' || lower == '£0' || lower == '£0.00') return 'Free';
      final cleaned = lower.replaceAll('£', '').trim();
      final parsed = num.tryParse(cleaned);
      if (parsed != null) {
        return parsed <= 0 ? 'Free' : '£${parsed.toStringAsFixed(2)}';
      }
      return price;
    }
    return '£0.00';
  }

  Widget _buildDetailItem(String label, String value, {bool alignLeft = false, int maxLines = 1}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          if (alignLeft) SizedBox(width: double.infinity),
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
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E232C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              text: 'Back to Home',
              onPressed: () => Get.offAllNamed(AppRoutes.main),
            ),
            SizedBox(height: 16.h),
            TextButton(
              onPressed: () {
                Get.offAllNamed(AppRoutes.main, arguments: 3);
              },
              child: Text(
                'View Appointments',
                style: TextStyle(
                  color: const Color(0xFF1E232C),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
