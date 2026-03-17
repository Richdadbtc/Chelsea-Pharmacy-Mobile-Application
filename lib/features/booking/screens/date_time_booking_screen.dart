import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/booking_controller.dart';
import 'package:intl/intl.dart';

class DateTimeBookingScreen extends GetView<BookingController> {
  const DateTimeBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Date & Time'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'When do you want to consult?',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 32.h),
            Text('Select Date', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            _buildDatePicker(context),
            SizedBox(height: 32.h),
            Text('Select Time', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            _buildTimePicker(context),
            SizedBox(height: 48.h),
            Obx(() => CustomButton(
                  text: 'Confirm Booking',
                  onPressed: controller.confirmBooking,
                  isLoading: controller.isLoading.value,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return Obx(() {
      final selectedDate = controller.selectedDate.value;
      return InkWell(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(const Duration(days: 30)),
          );
          if (date != null) {
            controller.selectedDate.value = date;
          }
        },
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.grey.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.calendar_today, color: AppColors.primary),
              SizedBox(width: 16.w),
              Text(
                selectedDate == null ? 'Select a date' : DateFormat('EEE, MMM d, yyyy').format(selectedDate),
                style: TextStyle(fontSize: 16.sp),
              ),
              const Spacer(),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTimePicker(BuildContext context) {
    final List<String> times = [
      '09:00 AM',
      '10:00 AM',
      '11:00 AM',
      '01:00 PM',
      '02:00 PM',
      '03:00 PM',
      '04:00 PM',
    ];

    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: times.map((time) {
        return Obx(() {
          final isSelected = controller.selectedTime.value == time;
          return InkWell(
            onTap: () => controller.selectedTime.value = time,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: isSelected ? AppColors.primary : AppColors.grey.withValues(alpha: 0.3)),
              ),
              child: Text(
                time,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14.sp,
                  color: isSelected ? AppColors.white : AppColors.dark,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        });
      }).toList(),
    );
  }
}
