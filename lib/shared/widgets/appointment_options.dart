import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../features/appointment/controllers/appointment_controller.dart';
import 'custom_button.dart';

void showAppointmentOptions(BuildContext context, Map<String, dynamic> appointment) {
  Get.bottomSheet(
    Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Appointment Option',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            const Divider(),
            SizedBox(height: 16.h),
            _buildOptionItem(
              icon: Icons.calendar_today_outlined,
              iconColor: const Color(0xFF4A80F0),
              iconBgColor: const Color(0xFFE7EEFF),
              title: 'Reschedule',
              subtitle: 'Change date or time',
              onTap: () {
                Get.back();
                _showRescheduleSheet(context, appointment);
              },
            ),
            SizedBox(height: 24.h),
            _buildOptionItem(
              icon: Icons.close,
              iconColor: Colors.red,
              iconBgColor: Colors.red.withValues(alpha: 0.1),
              title: 'Cancel Appointment',
              subtitle: 'This cannot be undone',
              titleColor: Colors.red,
              onTap: () {
                Get.back();
                _showCancellationReasonSheet(context, appointment);
              },
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

Widget _buildOptionItem({
  required IconData icon,
  required Color iconColor,
  required Color iconBgColor,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
  Color? titleColor,
}) {
  return InkWell(
    onTap: onTap,
    child: Row(
      children: [
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: iconBgColor,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 24.sp),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: titleColor ?? const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

void _showRescheduleSheet(BuildContext context, Map<String, dynamic> appointment) {
  final AppointmentController controller = Get.find();
  Get.bottomSheet(
    Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reschedule Appointment',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.close, size: 24.sp),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            const Divider(),
            SizedBox(height: 16.h),
            Text(
              'Select Available Date',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
              ),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 100.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.availableDates.length,
                itemBuilder: (context, index) {
                  return Obx(() {
                    final date = controller.availableDates[index];
                    final isSelected = controller.selectedRescheduleDate.value == index;
                    final isAvailable = (date['isAvailable'] as bool?) ?? true;
                    return GestureDetector(
                      onTap: isAvailable ? () => controller.selectedRescheduleDate.value = index : null,
                      child: Container(
                        width: 70.w,
                        margin: EdgeInsets.only(right: 12.w),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : (isAvailable ? Colors.white : Colors.grey.shade100),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : Colors.grey.shade200,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              date['day'] as String,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              date['date'] as String,
                              style: TextStyle(
                                color: isSelected ? Colors.white : const Color(0xFF1E232C),
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              date['month'] as String,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Select Available Time',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
              ),
            ),
            SizedBox(height: 16.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 12.h,
                crossAxisSpacing: 12.w,
                childAspectRatio: 2.2,
              ),
              itemCount: controller.availableTimes.length,
              itemBuilder: (context, index) {
                return Obx(() {
                  final isSelected = controller.selectedRescheduleTime.value == index;
                  return GestureDetector(
                    onTap: () => controller.selectedRescheduleTime.value = index,
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : Colors.grey.shade200,
                        ),
                      ),
                      child: Text(
                        controller.availableTimes[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : const Color(0xFF1E232C),
                          fontSize: 12.sp,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: 'Continue',
              onPressed: () {
                Get.back();
                _showConfirmRescheduleSheet(context, appointment);
              },
              backgroundImage: 'assets/icons/main_button.png',
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

void _showConfirmRescheduleSheet(BuildContext context, Map<String, dynamic> appointment) {
  final AppointmentController controller = Get.find();
  Get.bottomSheet(
    Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Confirm Reschedule',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            const Divider(),
            SizedBox(height: 16.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildConfirmItem('Service', appointment['title'] ?? 'Prescription Consultation'),
                  SizedBox(height: 16.h),
                  _buildConfirmItem('New Date', 'Wednesday, 18 February 2026'),
                  SizedBox(height: 16.h),
                  _buildConfirmItem('New Time', '9:30 AM'),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: 'Confirm Changes',
              onPressed: () {
                Get.back();
                controller.rescheduleAppointment(
                  appointment['id'],
                  'Wednesday, 18 February 2026',
                  '9:30 AM',
                );
              },
              backgroundImage: 'assets/icons/main_button.png',
            ),
            SizedBox(height: 16.h),
            Center(
              child: TextButton(
                onPressed: () {
                  Get.back();
                  _showRescheduleSheet(context, appointment);
                },
                child: Text(
                  'Go Back',
                  style: TextStyle(
                    color: const Color(0xFF1E232C),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

void _showCancellationReasonSheet(BuildContext context, Map<String, dynamic> appointment) {
  final AppointmentController controller = Get.find();
  controller.selectedCancellationReason.value = ''; // Reset selection
  Get.bottomSheet(
    Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Booking Details',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            const Divider(),
            SizedBox(height: 24.h),
            Text(
              'Reason for cancellation',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
              ),
            ),
            SizedBox(height: 16.h),
            Column(
              children: controller.cancellationReasons.map((reason) {
                return Obx(() {
                  final isSelected = controller.selectedCancellationReason.value == reason;
                  return GestureDetector(
                    onTap: () => controller.selectedCancellationReason.value = reason,
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 12.h),
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        reason,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                    ),
                  );
                });
              }).toList(),
            ),
            SizedBox(height: 12.h),
            Obx(() {
              final isEnabled = controller.selectedCancellationReason.value.isNotEmpty;
              return CustomButton(
                text: 'Confirm Cancellation',
                onPressed: isEnabled ? () {
                  Get.back();
                  _showCancelConfirmationDialog(context, appointment);
                } : () {},
                backgroundColor: isEnabled ? Colors.red.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.1),
                textColor: isEnabled ? Colors.white : Colors.white.withValues(alpha: 0.5),
              );
            }),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

void _showCancelConfirmationDialog(BuildContext context, Map<String, dynamic> appointment) {
  final AppointmentController controller = Get.find();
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
              'Cancel Appointment?',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Are you sure you want to cancel this appointment? This cannot be undone.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            SizedBox(height: 32.h),
            CustomButton(
              text: 'Cancel Appointment',
              onPressed: () {
                Get.back();
                controller.cancelAppointment(appointment['id']);
              },
              backgroundColor: const Color(0xFFF24E4E),
            ),
            SizedBox(height: 16.h),
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Keep',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildConfirmItem(String label, String value) {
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
