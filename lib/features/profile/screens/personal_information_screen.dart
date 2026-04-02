import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../shared/widgets/custom_text_field.dart';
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
        backgroundColor: AppColors.background,
        leading: const CustomBackButton(),
        title: Text(
          'Personal Information',
          style: TextStyle(
            color: Colors.black,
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
                    CustomTextField(
                      controller: controller.firstNameController,
                      label: 'First Name',
                      hint: 'Enter first name',
                      prefixIcon: Icons.person_outline,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.lastNameController,
                      label: 'Last Name',
                      hint: 'Enter last name',
                      prefixIcon: Icons.person_outline,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.emailController,
                      label: 'Email Address',
                      hint: 'you@example.com',
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Icons.mail_outline,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.phoneController,
                      label: 'Phone',
                      hint: '+44 5858 895 5',
                      keyboardType: TextInputType.phone,
                      prefixIcon: Icons.phone_outlined,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.dobController,
                      label: 'Date of Birth',
                      hint: 'DD/MM/YYYY',
                      prefixIcon: Icons.calendar_today_outlined,
                      readOnly: true,
                      onTap: () => controller.selectDateOfBirth(context),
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
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Obx(() {
                  final isTyping = controller.isTyping.value;
                  final isLoading = controller.isLoading.value;
                  return CustomButton(
                    text: 'Save Changes',
                    onPressed: controller.saveProfileChanges,
                    isActive: isTyping,
                    isLoading: isLoading,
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
                  UIUtils.showSuccess('Your account has been successfully removed.');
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
