import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/booking_controller.dart';

class BookingDetailsScreen extends GetView<BookingController> {
  const BookingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = controller.selectedService.value;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Book Appointment',
              style: TextStyle(
                color: const Color(0xFF1E232C),
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              service?['title'] ?? 'Service',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14.sp,
              ),
            ),
          ],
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
                  CustomTextField(
                    controller: controller.fullNameController,
                    label: 'Full Name',
                    hint: 'Enter your name',
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: 24.h),
                  CustomTextField(
                    controller: controller.bookingEmailController,
                    label: 'Email',
                    hint: 'Enter your email',
                    keyboardType: TextInputType.emailAddress,
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: 24.h),
                  CustomTextField(
                    controller: controller.bookingPhoneController,
                    label: 'Phone Number',
                    hint: 'Enter your phone number',
                    keyboardType: TextInputType.phone,
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: 24.h),
                  CustomTextField(
                    controller: controller.bookingDobController,
                    label: 'Date of Birth',
                    hint: 'mm/dd/yy',
                    readOnly: true,
                    onTap: () => controller.selectBookingDob(context),
                    fillColor: Colors.white,
                    suffixIcon: Icon(Icons.calendar_today_outlined, size: 20.sp, color: const Color(0xFF1E232C)),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'What do you need? (Optional)',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.dark,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: TextField(
                      controller: controller.additionalInfoController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Any additional information...',
                        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                        border: InputBorder.none,
                      ),
                    ),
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
          final isLoading = controller.isLoading.value;
          return CustomButton(
            text: 'Proceed',
            onPressed: isTyping ? controller.submitBookingDetails : () {},
            isLoading: isLoading,
            backgroundImage: isTyping ? AppAssets.mainButton : null,
            gradientColors: isTyping
                ? null
                : const [
                    Color(0xFF86A8C4),
                    Color(0xFFA1D1D2),
                  ],
          );
        }),
      ),
    );
  }
}
