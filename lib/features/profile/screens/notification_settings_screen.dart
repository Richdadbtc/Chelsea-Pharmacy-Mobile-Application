import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_back_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_colors.dart';

class NotificationSettingsScreen extends GetView<ProfileController> {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        leading: const CustomBackButton(),
        title: Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Obx(() => _buildNotificationToggle(
                      icon: Icons.notifications_none_outlined,
                      title: 'Push Notifications',
                      subtitle: 'Receive push notifications on your device',
                      value: controller.pushNotifications.value,
                      onChanged: (val) => controller.pushNotifications.value = val,
                    )),
                _buildDivider(),
                Obx(() => _buildNotificationToggle(
                      icon: Icons.mail_outline,
                      title: 'Email Notifications',
                      subtitle: 'Get updates sent to your email',
                      value: controller.emailNotifications.value,
                      onChanged: (val) => controller.emailNotifications.value = val,
                    )),
                _buildDivider(),
                Obx(() => _buildNotificationToggle(
                      iconWidget: SvgPicture.asset(
                        'assets/icons/cart_icon.svg',
                        width: 24.sp,
                        height: 24.sp,
                        colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                      ),
                      title: 'Order Updates',
                      subtitle: 'Track your order status changes',
                      value: controller.orderUpdates.value,
                      onChanged: (val) => controller.orderUpdates.value = val,
                    )),
                _buildDivider(),
                Obx(() => _buildNotificationToggle(
                      icon: Icons.calendar_today_outlined,
                      title: 'Appointment Reminders',
                      subtitle: 'Reminders before your appointments',
                      value: controller.appointmentReminders.value,
                      onChanged: (val) => controller.appointmentReminders.value = val,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationToggle({
    IconData? icon,
    Widget? iconWidget,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: iconWidget ?? Icon(
            icon!,
            color: AppColors.primary,
            size: 22.sp,
          ),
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
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: Colors.grey[200],
            inactiveThumbColor: Colors.white,
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 0.5,
      color: Colors.grey[100],
      indent: 20.w,
      endIndent: 20.w,
    );
  }
}
