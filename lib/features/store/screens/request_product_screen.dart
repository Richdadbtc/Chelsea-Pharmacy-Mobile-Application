import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/store_controller.dart';
import '../../../core/utils/ui_utils.dart';

class RequestProductScreen extends GetView<StoreController> {
  const RequestProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const CustomBackButton(),
        title: Text(
          'Request Product',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Product Name',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: TextField(
                              controller: controller.requestProductNameController,
                              decoration: InputDecoration(
                                hintText: 'Enter the product name',
                                hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.all(16.w),
                              ),
                            ),
                          ),
                          SizedBox(height: 24.h),
                          Text.rich(
                            TextSpan(
                              text: 'Description ',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              children: [
                                TextSpan(
                                  text: '(optional)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: TextField(
                              controller: controller.requestDescriptionController,
                              maxLines: 5,
                              decoration: InputDecoration(
                                hintText: 'Tell us more about the product',
                                hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.all(16.w),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Obx(() => CustomButton(
                      text: 'Submit Request',
                      onPressed: controller.submitProductRequest,
                      isActive: controller.isRequestTyping.value && !controller.isLoading.value,
                      gradientColors: const [
                        Color(0xFF2B578E),
                        AppColors.primary,
                      ],
                    )),
                  ),
                ],
              ),
            ),
            Obx(() => controller.isLoading.value ? UIUtils.loadingSpinner() : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
