import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const CustomBackButton(),
        title: Text(
          service?['title'] ?? service?['name'] ?? 'Flu Vaccination',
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
                  _buildDropdownQuestion(
                    'Which flu vaccine would you prefer?',
                    '',
                    controller.selectedVaccinePreference,
                    options: [
                      'Standard Flu Vaccine',
                      'Egg-free Flu Vaccine',
                      'Flu nasal spray',
                      'High-dose Flu Vaccine',
                    ],
                  ),
                  SizedBox(height: 16.h),
                  _buildDropdownQuestion(
                    'Do you have any of the following conditions?',
                    'Select all that apply',
                    null,
                    multiState: controller.selectedConditions,
                    options: [
                      'Asthma',
                      'Diabetes',
                      'Heart Disease',
                      'Kidney Disease',
                      'Weakened immune system',
                    ],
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
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFE7F6F6),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.verified_user_outlined, color: const Color(0xFF279F99), size: 24.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              'These medical questions help our doctors treat you safely. Your answers are kept confidential.',
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF279F99),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(String question, Widget child, {String? secondaryText}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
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
                if (secondaryText != null)
                  TextSpan(
                    text: ' ($secondaryText)',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.grey.shade400,
                      fontWeight: FontWeight.normal,
                    ),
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
        borderRadius: BorderRadius.circular(25.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFE7F6F6) : const Color(0xFFF4F6F9),
            borderRadius: BorderRadius.circular(25.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? const Color(0xFF279F99) : Colors.grey.shade600,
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: TextField(
          controller: textController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Type your answer',
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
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
              borderRadius: BorderRadius.circular(25.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFE7F6F6) : const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? const Color(0xFF279F99) : Colors.grey.shade600,
                  ),
                ),
              ),
            );
          });
        }).toList(),
      ),
    );
  }

  Widget _buildDropdownQuestion(
    String question,
    String secondaryText,
    RxString? state, {
    RxList<String>? multiState,
    required List<String> options,
  }) {
    return _buildQuestionCard(
      question,
      secondaryText: secondaryText,
      Obx(() {
        String displayText = 'Select an Option';
        if (state != null && state.value.isNotEmpty) {
          displayText = state.value;
        } else if (multiState != null && multiState.isNotEmpty) {
          displayText = multiState.join(', ');
        }

        return GestureDetector(
          onTap: () {
            if (state != null) {
              _showSingleSelectionSheet(question, options, state);
            } else if (multiState != null) {
              _showMultiSelectionSheet(question, secondaryText, options, multiState);
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    displayText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: (state?.value.isEmpty ?? multiState?.isEmpty ?? true)
                          ? Colors.grey.shade500
                          : const Color(0xFF1E232C),
                    ),
                  ),
                ),
                Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade400, size: 24.sp),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _showSingleSelectionSheet(String title, List<String> options, RxString state) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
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
            SizedBox(height: 16.h),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: options.length,
                separatorBuilder: (context, index) => SizedBox(height: 12.h),
                itemBuilder: (context, index) {
                  final option = options[index];
                  return Obx(() {
                    final isSelected = state.value == option;
                    return GestureDetector(
                      onTap: () {
                        state.value = option;
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F6F9),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              option,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                color: const Color(0xFF1E232C),
                              ),
                            ),
                            if (isSelected)
                              Icon(Icons.check_circle, color: const Color(0xFF2FA6A8), size: 24.sp),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showMultiSelectionSheet(String title, String subtitle, List<String> options, RxList<String> state) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      if (subtitle.isNotEmpty)
                        Text(
                          '($subtitle)',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey.shade400,
                          ),
                        ),
                    ],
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
            SizedBox(height: 16.h),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: options.length,
                separatorBuilder: (context, index) => SizedBox(height: 12.h),
                itemBuilder: (context, index) {
                  final option = options[index];
                  return Obx(() {
                    final isSelected = state.contains(option);
                    return GestureDetector(
                      onTap: () {
                        if (isSelected) {
                          state.remove(option);
                        } else {
                          state.add(option);
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F6F9),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: isSelected ? const Color(0xFF2FA6A8) : Colors.grey.shade400,
                              size: 24.sp,
                            ),
                            SizedBox(width: 16.w),
                            Text(
                              option,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                color: const Color(0xFF1E232C),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: 'Confirm',
              onPressed: () => Get.back(),
              backgroundImage: 'assets/icons/main_button.png',
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildBottomAction() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Obx(() {
          final bool isComplete = controller.isTyping.value;
          return Container(
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              gradient: isComplete 
                ? const LinearGradient(
                    colors: [Color(0xFFBCCCDD), Color(0xFFAFDDE0)],
                  )
                : LinearGradient(
                    colors: [
                      const Color(0xFFBCCCDD).withOpacity(0.5),
                      const Color(0xFFAFDDE0).withOpacity(0.5),
                    ],
                  ),
            ),
            child: ElevatedButton(
              onPressed: isComplete ? controller.submitQuestionnaire : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'Book a Service',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
