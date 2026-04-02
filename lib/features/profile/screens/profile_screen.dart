import 'package:chelsea_pharmacy/features/auth/controllers/auth_controller.dart';
import 'package:chelsea_pharmacy/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: AppColors.background,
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
                    color: const Color(0xFF1E232C),
                  ),
                ),
              ),
              Obx(() => authController.currentUser.value != null 
                ? _buildProfileHeader() 
                : _buildGuestHeader()),
              SizedBox(height: 32.h),
              _buildSectionTitle('ACCOUNT'),
              _buildProfileItem(
                icon: Icons.person_outline,
                title: 'Personal Information',
                subtitle: 'View and update your details',
                onTap: () => _handleProtectedNavigation(AppRoutes.personalInfo),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.security_outlined,
                title: 'Security',
                subtitle: 'Change & Update password',
                onTap: () => _handleProtectedNavigation(AppRoutes.password),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.location_on_outlined,
                title: 'Addresses',
                subtitle: 'Manage your saved addresses',
                onTap: () => _handleProtectedNavigation(AppRoutes.addresses),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.credit_card_outlined,
                title: 'Payment Method',
                subtitle: 'Manage your cards',
                onTap: () => _handleProtectedNavigation(AppRoutes.paymentMethods),
              ),
              SizedBox(height: 16.h),
              _buildSectionTitle('ACTIVITY'),
              _buildProfileItem(
                iconWidget: SvgPicture.asset(
                  'assets/icons/cart_icon.svg',
                  width: 24.sp,
                  height: 24.sp,
                  colorFilter: const ColorFilter.mode(Color(0xFF2FA6A8), BlendMode.srcIn),
                ),
                title: 'Orders',
                subtitle: 'Track your pharmacy orders',
                onTap: () => _handleProtectedNavigation(AppRoutes.orders),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.description_outlined,
                title: 'Prescriptions',
                subtitle: 'Manage your prescription',
                onTap: () => _handleProtectedNavigation(AppRoutes.prescription),
              ),
              _buildDivider(),
              _buildProfileItem(
                icon: Icons.notifications_none_outlined,
                title: 'Notifications',
                subtitle: 'Manage alerts',
                onTap: () => _handleProtectedNavigation(AppRoutes.notificationSettings),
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
              Obx(() => authController.currentUser.value != null 
                ? Column(
                    children: [
                      SizedBox(height: 32.h),
                      _buildLogoutButton(),
                    ],
                  )
                : const SizedBox.shrink()),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGuestHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: const BoxDecoration(
              color: Color(0xFF2FA6A8),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.sentiment_satisfied_alt_outlined, color: Colors.white, size: 32.sp),
          ),
          SizedBox(height: 20.h),
          Text(
            'You\'re browsing as a guest',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Sign in to unlock all features, track orders, and save your prescriptions.',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade500,
              height: 1.4,
            ),
          ),
          SizedBox(height: 24.h),
          CustomButton(
            text: 'Sign In or Create Account',
            onPressed: _showAuthPromptModal,
            backgroundImage: 'assets/icons/main_button.png',
          ),
        ],
      ),
    );
  }

  void _handleProtectedNavigation(String route) {
    final authController = Get.find<AuthController>();
    if (authController.isLoggedIn.value) {
      Get.toNamed(route);
    } else {
      _showAuthPromptModal();
    }
  }

  void _showAuthPromptModal() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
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
            ),
            SizedBox(height: 12.h),
            Text(
              'Sign in to Chelsea\nPharmacy',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
                height: 1.2,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Create an account or sign in to access your orders, prescriptions, payment methods, and more.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade500,
                height: 1.5,
              ),
            ),
            SizedBox(height: 32.h),
            CustomButton(
              text: 'Sign In',
              onPressed: () {
                Get.back();
                Get.toNamed(AppRoutes.login);
              },
              backgroundImage: 'assets/icons/main_button.png',
            ),
            SizedBox(height: 16.h),
            CustomButton(
              text: 'Create an Account',
              onPressed: () {
                Get.back();
                Get.toNamed(AppRoutes.signup);
              },
              backgroundColor: Colors.white,
              textColor: const Color(0xFF2FA6A8),
              borderSide: const BorderSide(color: Color(0xFF2FA6A8)),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
      isScrollControlled: true,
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
              Obx(() => Text(
                controller.userName.value,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              )),
              SizedBox(height: 4.h),
              Obx(() => Text(
                controller.userEmail.value,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              )),
              SizedBox(height: 8.h),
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
        minLeadingWidth: 0,
        horizontalTitleGap: 12.w,
        leading: Container(
          width: 40.w,
          height: 40.w,
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: iconWidget != null
              ? SizedBox(
                  width: 22.sp,
                  height: 22.sp,
                  child: Center(child: iconWidget),
                )
              : Icon(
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
      padding: EdgeInsets.only(left: 76.w),
      child: Divider(
        height: 1,
        thickness: 0.5,
        color: Colors.grey[200],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      color: Colors.white,
      child: InkWell(
        onTap: _showLogoutConfirmationModal,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout,
                  color: Colors.red[400],
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[400],
                ),
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right,
                color: Colors.grey.shade400,
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutConfirmationModal() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Log Out?',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Are you sure you want to log out of your account? You\'ll need to sign in again to access your profile.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Yes, Log Out',
                onPressed: () {
                  Get.back();
                  controller.logout();
                },
                backgroundImage: 'assets/icons/main_button.png',
              ),
              SizedBox(height: 16.h),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xFF1E232C),
                    fontWeight: FontWeight.bold,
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
