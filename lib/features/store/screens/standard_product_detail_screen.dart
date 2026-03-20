import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/store_controller.dart';
import '../../../core/utils/ui_utils.dart';

class StandardProductDetailScreen extends GetView<StoreController> {
  const StandardProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = controller.selectedProduct.value;
    if (product == null) {
      return const Scaffold(body: Center(child: Text('No product selected')));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(product),
                      Transform.translate(
                        offset: Offset(0, -32.h),
                        child: Column(
                          children: [
                            _buildProductInfo(product),
                            _buildIntakeSelector(),
                            _buildSection('Product Details', product['description'] ?? 'Effective pain relief for headaches, toothaches, and fever reduction.'),
                            _buildSection('How to Use', 'Take 1-2 tablets every 4-6 hours as needed. Do not exceed 8 tablets in 24 hours.'),
                            _buildSection('Safety Information', 'Do not take with other paracetamol-containing products. Consult a doctor if symptoms persist.'),
                          ],
                        ),
                      ),
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ),
              _buildBottomAction(product),
            ],
          ),
          Obx(() => controller.isLoading.value 
              ? UIUtils.loadingSpinner() 
              : const SizedBox.shrink()),
        ],
      ),
    );
  }

  Widget _buildHeader(Map<String, dynamic> product) {
    return Stack(
      children: [
        Image.asset(
          product['image'],
          height: 320.h,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: 320.h,
            width: double.infinity,
            color: Colors.grey.shade100,
            child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 64.sp),
          ),
        ),
        Positioned(
          top: 50.h,
          left: 20.w,
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: EdgeInsets.all(10.w),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back, color: Colors.black, size: 20.sp),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductInfo(Map<String, dynamic> product) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product['category'].toString().toUpperCase(),
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.0,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            product['name'],
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            '£${product['price'].toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntakeSelector() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
            child: InkWell(
              onTap: controller.showIntakeSelection,
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.medication_outlined, color: AppColors.primary, size: 24.sp),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How do you want to take the medicine?',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E232C),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Obx(() => Text(
                            controller.selectedIntakeType.value.isEmpty 
                                ? 'Tap to select' 
                                : controller.selectedIntakeType.value.trim(),
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          )),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 24.sp),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String? content) {
    if (content == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          SizedBox(height: 24.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade500,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomAction(Map<String, dynamic> product) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 32.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quantity',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Row(
                    children: [
                      _buildQuantityButton(Icons.remove, () => controller.updateQuantity(false), isMinus: true),
                      SizedBox(width: 16.w),
                      Obx(() => Text(
                        controller.quantity.value.toString(),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      )),
                      SizedBox(width: 16.w),
                      _buildQuantityButton(Icons.add, () => controller.updateQuantity(true), isPlus: true),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Obx(() => CustomButton(
              text: 'Add to cart - £${(product['price'] * controller.quantity.value).toStringAsFixed(2)}',
              onPressed: controller.addToCart,
              isActive: true,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityButton(IconData icon, VoidCallback onTap, {bool isMinus = false, bool isPlus = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        width: 36.w,
        height: 36.w,
        decoration: BoxDecoration(
          color: isPlus ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon, 
          size: 20.sp, 
          color: isPlus ? AppColors.primary : (isMinus ? Colors.grey.shade300 : Colors.black)
        ),
      ),
    );
  }
}
