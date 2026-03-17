import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/booking_controller.dart';

class MedicalQuestionnaireScreen extends GetView<BookingController> {
  const MedicalQuestionnaireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Questionnaire'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Help us understand your health needs better.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 32.h),
            CustomTextField(
              controller: controller.conditionsController,
              label: 'Any existing medical conditions?',
              hint: 'e.g. Hypertension, Diabetes',
              keyboardType: TextInputType.multiline,
              onChanged: (_) => controller.isTyping.refresh(),
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              controller: controller.medicationsController,
              label: 'Are you currently taking any medications?',
              hint: 'List your medications',
              keyboardType: TextInputType.multiline,
              onChanged: (_) => controller.isTyping.refresh(),
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              controller: controller.allergiesController,
              label: 'Do you have any allergies?',
              hint: 'List your allergies',
              keyboardType: TextInputType.multiline,
              onChanged: (_) => controller.isTyping.refresh(),
            ),
            SizedBox(height: 48.h),
            Obx(() => CustomButton(
              text: 'Continue',
              onPressed: controller.submitQuestionnaire,
              backgroundImage: controller.isTyping.value ? AppAssets.mainButton : null,
              gradientColors: controller.isTyping.value ? null : const [
                Color(0xFF86A8C4),
                Color(0xFFA1D1D2),
              ],
            )),
          ],
        ),
      ),
    );
  }
}
