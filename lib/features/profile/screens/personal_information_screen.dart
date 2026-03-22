import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';

class PersonalInformationScreen extends GetView<ProfileController> {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leadingWidth: 80.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 24.w),
          child: const CustomBackButton(),
        ),
        title: Text(
          'Personal Information',
          style: TextStyle(
            color: const Color(0xFF1E232C),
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
                    _buildLabel('First Name'),
                    _buildInputField(
                      controller: controller.firstNameController,
                      hint: 'Ernest',
                      icon: Icons.person_outline,
                    ),
                    SizedBox(height: 24.h),
                    _buildLabel('Last Name'),
                    _buildInputField(
                      controller: controller.lastNameController,
                      hint: 'Ben',
                      icon: Icons.person_outline,
                    ),
                    SizedBox(height: 24.h),
                    _buildLabel('Email Address'),
                    _buildInputField(
                      controller: controller.emailController,
                      hint: 'est@gmail.com',
                      icon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 24.h),
                    _buildLabel('Phone'),
                    _buildInputField(
                      controller: controller.phoneController,
                      hint: '+44 5858 895 5',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: 24.h),
                    _buildLabel('Date of Birth'),
                    _buildInputField(
                      controller: controller.dobController,
                      hint: '09/2/1992',
                      icon: Icons.calendar_today_outlined,
                      readOnly: true,
                      onTap: () {
                        // Show date picker
                      },
                    ),
                    SizedBox(height: 48.h),
                    Center(
                      child: GestureDetector(
                        onTap: _showDeleteConfirmationModal,
                        child: Text(
                          'Delete Account',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.red[400],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
            Container(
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
                child: Obx(() {
                  final isTyping = controller.isTyping.value;
                  return CustomButton(
                    text: 'Save Changes',
                    onPressed: () {
                      Get.back();
                    },
                    isActive: isTyping,
                    backgroundImage: 'assets/icons/main_button.png',
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF1E232C),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Container(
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
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        keyboardType: keyboardType,
        style: TextStyle(
          fontSize: 14.sp,
          color: const Color(0xFF1E232C),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(
            icon,
            color: Colors.grey.shade400,
            size: 22.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        ),
      ),
    );
  }

  void _showDeleteConfirmationModal() {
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
                'Delete Account?',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'This action is permanent and cannot be undone. All your data, order history, and saved information will be erased.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Delete My Account',
                onPressed: () {
                  Get.back();
                  // Handle actual deletion logic here
                  Get.snackbar(
                    'Account Deleted',
                    'Your account has been successfully removed.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red[400],
                    colorText: Colors.white,
                  );
                  Get.find<AuthController>().logout();
                },
                backgroundColor: Colors.red[500],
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
