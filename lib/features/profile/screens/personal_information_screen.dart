import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';

class PersonalInformationScreen extends GetView<ProfileController> {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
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
                      label: 'First Name',
                      hint: 'Ernest',
                      prefixIcon: Icons.person_outline,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      label: 'Last Name',
                      hint: 'Ben',
                      prefixIcon: Icons.person_outline,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      label: 'Email Address',
                      hint: 'est@gmail.com',
                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      label: 'Phone',
                      hint: '+44 5858 895 5',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      label: 'Date of Birth',
                      hint: '09/2/1992',
                      prefixIcon: Icons.calendar_today_outlined,
                      readOnly: true,
                      onTap: () {
                        // Show date picker
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: CustomButton(
                text: 'Save Changes',
                onPressed: () {
                  Get.back();
                },
                gradientColors: const [Color(0xFF2B578E), Color(0xFF2FA6A8)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
