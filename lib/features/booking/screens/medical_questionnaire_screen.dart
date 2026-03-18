import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/booking_controller.dart';

class MedicalQuestionnaireScreen extends GetView<BookingController> {
  const MedicalQuestionnaireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = controller.selectedService.value;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          service?['title'] ?? 'Medical Questionnaire',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: const Color(0xFF1E232C),
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoBox(),
                  SizedBox(height: 24.h),
                  _buildYesNoQuestion(
                    'Do you have any allergies, particularly to eggs?',
                    controller.hasAllergies,
                  ),
                  SizedBox(height: 16.h),
                  _buildTextQuestion(
                    'Have you had a severe reaction to a flu vaccine before?',
                    controller.reactionController,
                  ),
                  SizedBox(height: 16.h),
                  _buildChoiceQuestion(
                    'Are you currently feeling unwell or have a fever?',
                    [
                      'Less than a week',
                      'More than 3 months',
                      '1-3 months',
                      '1-4 weeks',
                    ],
                    controller.unwellDuration,
                  ),
                  SizedBox(height: 16.h),
                  _buildYesNoQuestion(
                    'Are you pregnant or breastfeeding?',
                    controller.isPregnant,
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.verified_user_outlined, color: AppColors.primary, size: 20.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'These medical questions help our doctors treat you safely. Your answers are kept confidential.',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(String question, Widget child) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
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
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: question,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1E232C),
                    height: 1.4,
                  ),
                ),
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: Colors.red, fontSize: 15.sp),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          child,
        ],
      ),
    );
  }

  Widget _buildYesNoQuestion(String question, Rxn<bool> state) {
    return _buildQuestionCard(
      question,
      Obx(() => Row(
        children: [
          _buildOptionButton('No', state.value == false, () => state.value = false),
          SizedBox(width: 12.w),
          _buildOptionButton('Yes', state.value == true, () => state.value = true),
        ],
      )),
    );
  }

  Widget _buildOptionButton(String label, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.transparent,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColors.primary : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextQuestion(String question, TextEditingController textController) {
    return _buildQuestionCard(
      question,
      Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: TextField(
          controller: textController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Type your answer',
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildChoiceQuestion(String question, List<String> options, RxString state) {
    return _buildQuestionCard(
      question,
      Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        children: options.map((option) {
          return Obx(() {
            final isSelected = state.value == option;
            return InkWell(
              onTap: () => state.value = option,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                  ),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? AppColors.primary : Colors.grey.shade600,
                  ),
                ),
              ),
            );
          });
        }).toList(),
      ),
    );
  }

  Widget _buildBottomAction() {
    return Container(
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
            text: 'Book a Service',
            onPressed: controller.submitQuestionnaire,
            backgroundImage: isTyping ? AppAssets.mainButton : null,
            gradientColors: isTyping ? null : const [
              Color(0xFF86A8C4),
              Color(0xFFA1D1D2),
            ],
          );
        }),
      ),
    );
  }
}
