import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/appointment_options.dart';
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
                      return RepaintBoundary(
                        child: _buildAppointmentCard(context, appointments[index]),
                      );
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
                color: AppColors.primary.withValues(alpha: 0.1),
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
        child: Row(
          children: [
            _buildTabItem(0, 'Upcoming'),
            _buildTabItem(1, 'Past'),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Obx(() {
          final isSelected = controller.selectedTab.value == index;
          final count = index == 0 
              ? controller.upcomingAppointments.length 
              : controller.pastAppointments.length;
              
          return Container(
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
          );
        }),
      ),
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

  void _showAppointmentOptions(BuildContext context, Map<String, dynamic> appointment) {
    showAppointmentOptions(context, appointment);
  }

  Widget _buildAppointmentCard(BuildContext context, Map<String, dynamic> appointment) {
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
                          onPressed: () => _showAppointmentOptions(context, appointment),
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
    final String? actionLabel = appointment['action'];
    final String status = appointment['status'] ?? 'Pending';

    final type = (appointment['type'] ?? '').toString();
    final isOnline = type.toLowerCase().contains('online');
    final canJoin = isOnline && controller.canJoinConsultation(appointment);
    final statusLower = status.toLowerCase();
    final showJoin = isOnline && controller.selectedTab.value == 0 && statusLower != 'cancelled' && statusLower != 'completed';
    if (showJoin) {
      return CustomButton(
        text: 'Join Consultation',
        onPressed: () => controller.joinConsultation(appointment),
        isActive: canJoin,
        gradientColors: canJoin ? const [Color(0xFF2B578E), Color(0xFF2FA6A8)] : null,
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
