import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/booking_controller.dart';
import '../../../routes/app_routes.dart';

class BookingSummaryScreen extends GetView<BookingController> {
  const BookingSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = controller.selectedService.value;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Booking Summary',
              style: TextStyle(
                color: const Color(0xFF1E232C),
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              service?['name'] ?? service?['title'] ?? 'Service',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  _buildDetailsCard(),
                  SizedBox(height: 32.h),
                  TextButton(
                    onPressed: () => Get.offNamed(
                      AppRoutes.bookingDateTime,
                      arguments: {'bookingSession': controller.exportBookingSession()},
                    ),
                    child: Text(
                      'Change Appointment Details',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildDetailsCard() {
    final service = controller.selectedService.value;
    final dynamic price = service?['price'];
    final num? numericPrice = _parsePrice(price);
    final bool isFree = numericPrice != null && numericPrice <= 0;
    final String totalText = isFree ? 'Free' : '£${(numericPrice ?? 0).toStringAsFixed(2)}';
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Appointment Details',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 24.h),
          _buildDetailItem('Service', service?['name'] ?? service?['title'] ?? ''),
          _buildDetailItem('Pharmacy', 'Chelsea'),
          _buildDetailItem(
            'Date & Time',
            '${DateFormat('MMM dd, yyyy').format(controller.selectedDate.value ?? DateTime.now())} at ${controller.selectedTime.value} GMT',
          ),
          _buildDetailItem('Appointment Type', '${controller.selectedConsultationType.value} Visit'),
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
                totalText,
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

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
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
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E232C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomAction() {
    final service = controller.selectedService.value;
    final dynamic price = service?['price'];
    final num? numericPrice = _parsePrice(price);
    final bool isFree = numericPrice != null && numericPrice <= 0;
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
        child: CustomButton(
          text: isFree ? 'Book for Free' : 'Book a Service',
          onPressed: controller.bookFromSummary,
        ),
      ),
    );
  }

  num? _parsePrice(dynamic price) {
    if (price == null) return null;
    if (price is num) return price;
    final raw = price.toString().trim();
    if (raw.isEmpty) return null;
    final lower = raw.toLowerCase();
    if (lower == 'free') return 0;
    final cleaned = lower.replaceAll('£', '').replaceAll(',', '').trim();
    return num.tryParse(cleaned);
  }
}
