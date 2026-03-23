import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../routes/app_routes.dart';
import '../../../core/utils/ui_utils.dart';
import '../controllers/appointment_controller.dart';

class AppointmentScreen extends GetView<AppointmentController> {
  const AppointmentScreen({super.key});

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case 'Rescheduled':
        bgColor = const Color(0xFFE7EEFF);
        textColor = const Color(0xFF4A80F0);
        break;
      case 'Awaiting Payment':
        bgColor = const Color(0xFFFFF4E7);
        textColor = const Color(0xFFFFA043);
        break;
      case 'Confirmed':
        bgColor = const Color(0xFFE7F6F6);
        textColor = const Color(0xFF2FA6A8);
        break;
      case 'Completed':
        bgColor = Colors.grey.shade100;
        textColor = Colors.grey.shade600;
        break;
      case 'Cancelled':
        bgColor = Colors.red.withValues(alpha: 0.1);
        textColor = Colors.red;
        break;
      default:
        bgColor = Colors.grey.shade100;
        textColor = Colors.grey.shade600;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade400, size: 20.sp),
        SizedBox(width: 12.w),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 15.sp,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Text(
                  'Appointment',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _buildTabBar(),
            ),
            Obx(() {
              final appointments = controller.selectedTab.value == 0
                  ? controller.upcomingAppointments
                  : controller.pastAppointments;
              
              if (appointments.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildEmptyState(),
                );
              }

              return SliverPadding(
                padding: EdgeInsets.all(24.w),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return _buildAppointmentCard(appointments[index]);
                    },
                    childCount: appointments.length,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final isUpcoming = controller.selectedTab.value == 0;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUpcoming ? Icons.calendar_today_outlined : Icons.history_outlined,
                size: 60.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              isUpcoming ? 'No upcoming appointments' : 'No past appointments',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              isUpcoming 
                ? "You don't have any appointments scheduled at the moment."
                : "Your past appointment history will appear here.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            if (isUpcoming) ...[
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Book a Service',
                onPressed: () => Get.toNamed(AppRoutes.services),
                gradientColors: const [Color(0xFF2B578E), AppColors.primary],
                width: 200.w,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: const Color(0xFFEDF1F3),
          borderRadius: BorderRadius.circular(50.r),
        ),
        child: Obx(() => Row(
          children: [
            _buildTabItem(0, 'Upcoming', controller.upcomingAppointments.length),
            _buildTabItem(1, 'Past', controller.pastAppointments.length),
          ],
        )),
      ),
    );
  }

  Widget _buildTabItem(int index, String label, int count) {
    final isSelected = controller.selectedTab.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(50.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF1E232C),
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w500,
                  fontSize: 16.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Container(
                width: 24.w,
                height: 24.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : const Color(0xFFF6F8F9),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    color: isSelected ? AppColors.primary : const Color(0xFF8391A1),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCancelConfirmationDialog(Map<String, dynamic> appointment) {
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

  void _showCancellationReasonSheet(Map<String, dynamic> appointment) {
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
                    _showCancelConfirmationDialog(appointment);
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

  void _showBookingDetailsSheet(Map<String, dynamic> appointment) {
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
            crossAxisAlignment: CrossAxisAlignment.center,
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
            // QR Code Section
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: Colors.grey.shade200,
                  style: BorderStyle.solid, // Simplified for UI purposes
                  width: 1.w,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.qr_code_2,
                    size: 150.sp,
                    color: const Color(0xFF2FA6A8),
                  ),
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
            // Booking Code Section
            GestureDetector(
              onTap: () {
                Clipboard.setData(const ClipboardData(text: '93JEDH'));
                UIUtils.showSuccess('Booking code copied to clipboard');
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  children: [
                    Text(
                      'Your Appointment Booking Code',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '93JEDH',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E232C),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Icon(
                          Icons.copy_outlined,
                          size: 24.sp,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Tap to copy - Present at pharmacy',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            // Appointment Info Section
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
                  SizedBox(height: 12.h),
                  _buildConfirmItem('Date', appointment['date'] ?? 'No Date'),
                  SizedBox(height: 12.h),
                  _buildConfirmItem('Time', appointment['time'] ?? 'No Time'),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: 'Done',
              onPressed: () => Get.back(),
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

  void _showRescheduleSheet(Map<String, dynamic> appointment) {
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
                  _showConfirmRescheduleSheet(appointment);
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

  void _showConfirmRescheduleSheet(Map<String, dynamic> appointment) {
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
                    _showRescheduleSheet(appointment);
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

  void _showAppointmentOptions(Map<String, dynamic> appointment) {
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
                  _showRescheduleSheet(appointment);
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
                  _showCancellationReasonSheet(appointment);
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

  Widget _buildAppointmentCard(Map<String, dynamic> appointment) {
    final bool canJoin = appointment['canJoin'] ?? false;
    final String status = appointment['status'] ?? 'Pending';
    final String? startsIn = appointment['startsIn'];

    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.appointmentDetails, arguments: appointment),
      child: Container(
        margin: EdgeInsets.only(bottom: 24.h),
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    appointment['title'] ?? 'Prescription Consultation',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(8.w, 0),
                  child: Row(
                    children: [
                      _buildStatusBadge(status),
                      if (controller.selectedTab.value == 0) ...[
                        SizedBox(width: 4.w),
                        IconButton(
                          onPressed: () => _showAppointmentOptions(appointment),
                          icon: Icon(Icons.more_vert, color: Colors.grey.shade400),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildInfoRow(Icons.calendar_today_outlined, appointment['date'] ?? 'No Date'),
            SizedBox(height: 12.h),
            _buildInfoRow(Icons.access_time, appointment['time'] ?? 'No Time'),
            SizedBox(height: 12.h),
            _buildInfoRow(
              appointment['type'] == 'Online Consultation' ? Icons.videocam_outlined : Icons.location_on_outlined,
              appointment['type'] ?? appointment['location'] ?? 'Chelsea Pharmacy',
            ),
            if (startsIn != null) ...[
              SizedBox(height: 16.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  startsIn,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
            SizedBox(height: 20.h),
            _buildCardAction(appointment),
          ],
        ),
      ),
    );
  }

  Widget _buildCardAction(Map<String, dynamic> appointment) {
    final bool canJoin = appointment['canJoin'] ?? false;
    final String? actionLabel = appointment['action'];
    final String status = appointment['status'] ?? 'Pending';

    if (canJoin) {
      return CustomButton(
        text: 'Join Consultation',
        onPressed: () => controller.joinConsultation(),
        gradientColors: const [Color(0xFF2B578E), Color(0xFF2FA6A8)],
      );
    }

    return Container(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          if (controller.selectedTab.value == 1) {
            Get.toNamed(AppRoutes.appointmentDetails, arguments: appointment);
          } else if (status == 'Awaiting Payment' || actionLabel == 'Booking Details') {
            _showBookingDetailsSheet(appointment);
          } else {
            // Default action or other specific actions
            _showBookingDetailsSheet(appointment); // Fallback to details for now
          }
        },
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colors.grey.shade200),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          padding: EdgeInsets.symmetric(vertical: 16.h),
        ),
        child: Text(
          controller.selectedTab.value == 0 ? (actionLabel ?? 'Booking Details') : 'Appointment Details',
          style: TextStyle(
            color: const Color(0xFF1E232C),
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
