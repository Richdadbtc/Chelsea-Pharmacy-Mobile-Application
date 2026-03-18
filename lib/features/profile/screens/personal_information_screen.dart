import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/constants/app_assets.dart';

class PersonalInformationScreen extends GetView<ProfileController> {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Personal Information',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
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
                      hint: 'Ernest',
                      prefixIcon: Icons.person_outline,
                      onChanged: (_) => controller.isTyping.refresh(),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.lastNameController,
                      label: 'Last Name',
                      hint: 'Ben',
                      prefixIcon: Icons.person_outline,
                      onChanged: (_) => controller.isTyping.refresh(),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.emailController,
                      label: 'Email Address',
                      hint: 'est@gmail.com',
                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (_) => controller.isTyping.refresh(),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.phoneController,
                      label: 'Phone',
                      hint: '+44 5858 895 5',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      onChanged: (_) => controller.isTyping.refresh(),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      controller: controller.dobController,
                      label: 'Date of Birth',
                      hint: '09/2/1992',
                      prefixIcon: Icons.calendar_today_outlined,
                      readOnly: true,
                      onTap: () {
                        // Show date picker
                      },
                      onChanged: (_) => controller.isTyping.refresh(),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Obx(() {
                final isTyping = controller.isTyping.value;
                return CustomButton(
                  text: 'Save Changes',
                  onPressed: () {
                    Get.back();
                  },
                  backgroundImage: isTyping ? AppAssets.mainButton : null,
                  gradientColors: isTyping ? null : const [
                    Color(0xFF86A8C4),
                    Color(0xFFA1D1D2),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
