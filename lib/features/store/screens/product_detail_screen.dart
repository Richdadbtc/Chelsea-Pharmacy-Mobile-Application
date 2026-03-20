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

class ProductDetailScreen extends GetView<StoreController> {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = controller.selectedProduct.value;
    if (product == null) {
      return const Scaffold(body: Center(child: Text('No product selected')));
    }

    return Scaffold(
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
                      _buildProductInfo(product),
                      if (product['requiresPrescription'] == true) 
                        _buildPrescriptionSection(),
                      _buildIntakeSelector(),
                      _buildSection('Product Details', product['description']),
                      _buildSection('How to Use', 'Take 1-2 tablets every 4-6 hours as needed. Do not exceed 8 tablets in 24 hours.'),
                      _buildSection('Safety Information', 'Do not take with other paracetamol-containing products. Consult a doctor if symptoms persist.'),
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

  Widget _buildPrescriptionSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          SizedBox(height: 16.h),
          Text(
            'Prescription Required',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'This medicine requires a valid prescription before purchase.',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade500,
              height: 1.4,
            ),
          ),
          SizedBox(height: 20.h),
          Obx(() {
            if (controller.hasUploadedPrescription.value) {
              return Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check,
                      color: AppColors.primary,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Prescription added',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E232C),
                          ),
                        ),
                        Text(
                          '${controller.selectedPrescriptionType.value} Prescription',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: controller.showPrescriptionTypeSelection,
                    child: Text(
                      'Change',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              );
            }
            return CustomButton(
              text: 'Add Prescription',
              onPressed: controller.showPrescriptionTypeSelection,
              backgroundColor: Colors.white,
              textColor: AppColors.primary,
              isActive: true,
            );
          }),
          SizedBox(height: 16.h),
          const Divider(),
        ],
      ),
    );
  }

  Widget _buildHeader(Map<String, dynamic> product) {
    return Stack(
      children: [
        Image.asset(
          product['image'],
          height: 300.h,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: 300.h,
            width: double.infinity,
            color: Colors.grey.shade100,
            child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 64.sp),
          ),
        ),
        Positioned(
          top: 40.h,
          left: 8.w,
          child: const CustomBackButton(),
        ),
      ],
    );
  }

  Widget _buildProductInfo(Map<String, dynamic> product) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      transform: Matrix4.translationValues(0, -24.h, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product['category'].toString().toUpperCase(),
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            product['name'],
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E232C),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            '£${product['price'].toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntakeSelector() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: InkWell(
        onTap: controller.showIntakeSelection,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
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
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E232C),
                      ),
                    ),
                    Obx(() => Text(
                      controller.selectedIntakeType.value.isEmpty 
                          ? 'Tap to select' 
                          : controller.selectedIntakeType.value.trim(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primary,
                      ),
                    )),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String? content) {
    if (content == null) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomAction(Map<String, dynamic> product) {
    return Container(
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
                Row(
                  children: [
                    _buildQuantityButton(Icons.remove, controller.decrementQuantity),
                    SizedBox(width: 20.w),
                    Obx(() => Text(
                      controller.quantity.value.toString(),
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    )),
                    SizedBox(width: 20.w),
                    _buildQuantityButton(Icons.add, controller.incrementQuantity),
                  ],
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Obx(() {
              final bool requiresPrescription = product['requiresPrescription'] ?? false;
              final bool canAddToCart = !requiresPrescription || controller.hasUploadedPrescription.value;
              
              return CustomButton(
                icon: SvgPicture.asset(
                  AppAssets.cartIcon,
                  width: 20.sp,
                  height: 20.sp,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
                text: 'Add to cart - £${product['price'].toStringAsFixed(2)}',
                onPressed: controller.addToCart,
                isActive: canAddToCart,
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, size: 20.sp, color: Colors.black),
      ),
    );
  }
}
