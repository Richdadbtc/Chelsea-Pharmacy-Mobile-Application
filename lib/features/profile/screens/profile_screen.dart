import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              _buildProfileHeader(),
              SizedBox(height: 32.h),
              _buildSectionTitle('ACCOUNT'),
              _buildProfileItem(
                icon: Icons.person_outline,
                title: 'Personal Information',
                subtitle: 'View and update your details',
                onTap: () => Get.toNamed(AppRoutes.personalInfo),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.security_outlined,
                title: 'Security',
                subtitle: 'Change & Update password',
                onTap: () => Get.toNamed(AppRoutes.password),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.location_on_outlined,
                title: 'Addresses',
                subtitle: 'Manage your saved addresses',
                onTap: () => Get.toNamed(AppRoutes.addresses),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.credit_card_outlined,
                title: 'Payment Method',
                subtitle: 'Manage your cards',
                onTap: () => Get.toNamed(AppRoutes.paymentMethods),
              ),
              _buildDivider(),
              _buildProfileItem(
                iconWidget: SvgPicture.asset(
                  AppAssets.cartIcon,
                  width: 24.sp,
                  height: 24.sp,
                  colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                ),
                title: 'My Cart',
                onTap: () => Get.toNamed(AppRoutes.cart),
              ),
              SizedBox(height: 16.h),
              _buildSectionTitle('ACTIVITY'),
              Obx(() => _buildProfileItem(
                iconWidget: SvgPicture.asset(
                  AppAssets.cartIcon,
                  width: 24.sp,
                  height: 24.sp,
                  colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                  ),
                title: 'Orders',
                subtitle: 'Track your pharmacy orders',
                onTap: () => Get.toNamed(AppRoutes.orders),
                trailing: controller.processingOrdersCount > 0 
                  ? Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${controller.processingOrdersCount}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : null,
              )),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.notifications_none_outlined,
                title: 'Notifications',
                subtitle: 'Manage alerts',
                onTap: () => Get.toNamed(AppRoutes.notificationSettings),
              ),
              SizedBox(height: 16.h),
              _buildSectionTitle('LEGAL & SUPPORT'),
              _buildProfileItem(
                icon: Icons.help_outline,
                title: 'Help Center',
                subtitle: 'Faqs, our support',
                onTap: () => Get.toNamed(AppRoutes.helpCentre),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.lock_outline,
                title: 'Terms & Conditions',
                onTap: () {},
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.security_outlined,
                title: 'Privacy Policy',
                onTap: () {},
              ),
              SizedBox(height: 32.h),
              _buildLogoutButton(),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      color: Colors.white,
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFC4C4C4),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(40.r),
                  child: controller.userProfileImage.value.isEmpty 
                    ? Icon(Icons.person, size: 40.sp, color: Colors.white)
                    : Image.asset(
                        controller.userProfileImage.value,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.person, size: 40.sp, color: Colors.white);
                        },
                      ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 14.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ernest Cruz',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4.h),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.personalInfo),
                child: Text(
                  'View Profile',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 8.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    IconData? icon,
    Widget? iconWidget,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return Container(
      color: Colors.white,
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        leading: Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: iconWidget ?? Icon(
            icon!,
            color: AppColors.primary,
            size: 22.sp,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                ),
              )
            : null,
        trailing: trailing ?? Icon(
          Icons.chevron_right,
          color: Colors.grey[400],
          size: 20.sp,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: EdgeInsets.only(left: 80.w),
      child: Divider(
        height: 1,
        thickness: 0.5,
        color: Colors.grey[200],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: InkWell(
        onTap: () => controller.logout(),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey[100]!),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.red[50]!,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout,
                  color: Colors.red,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Text(
                'Logo Out',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
