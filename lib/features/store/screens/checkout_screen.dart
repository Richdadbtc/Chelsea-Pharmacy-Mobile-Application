import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../controllers/store_controller.dart';

class CheckoutScreen extends GetView<StoreController> {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Payment & Delivery',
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
                  _buildStepper(),
                  SizedBox(height: 32.h),
                  _buildOrderItemsSummary(),
                  SizedBox(height: 32.h),
                  Text(
                    'Delivery Method',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  _buildDeliveryMethods(),
                  SizedBox(height: 32.h),
                  _buildDiscountSection(),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
          _buildBottomSummary(),
        ],
      ),
    );
  }

  Widget _buildStepper() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStep(Icons.check, 'Delivery', true, isCompleted: true),
          _buildStepLine(isActive: true),
          _buildStep(Icons.credit_card_outlined, 'Payment', true),
          _buildStepLine(),
          _buildStep(Icons.check_circle_outline, 'Confirmation', false),
        ],
      ),
    );
  }

  Widget _buildStep(IconData icon, String label, bool isActive, {bool isCompleted = false}) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: isCompleted 
                ? AppColors.primary 
                : (isActive ? AppColors.primary.withOpacity(0.1) : const Color(0xFFF9FAFB)),
            shape: BoxShape.circle,
            border: isCompleted ? null : Border.all(
              color: isActive ? AppColors.primary.withOpacity(0.2) : Colors.transparent,
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: isCompleted ? Colors.white : (isActive ? AppColors.primary : Colors.grey.shade300),
            size: 22.sp,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: isActive ? const Color(0xFF1E232C) : Colors.grey.shade400,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine({bool isActive = false}) {
    return Container(
      width: 40.w,
      height: 2.h,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }

  Widget _buildOrderItemsSummary() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => controller.isOrderItemsExpanded.toggle(),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Order Items',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E232C),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            '${controller.cartItems.length} items',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Obx(() => Icon(
                      controller.isOrderItemsExpanded.value 
                          ? Icons.keyboard_arrow_up 
                          : Icons.keyboard_arrow_down,
                      color: Colors.grey,
                    )),
                  ],
                ),
              ),
          ),
          Obx(() => controller.isOrderItemsExpanded.value
              ? Column(
                  children: controller.cartItems.map((item) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.asset(
                              item['image'],
                              width: 50.w,
                              height: 50.w,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 50.w,
                                height: 50.w,
                                color: Colors.grey.shade100,
                                child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 20.sp),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E232C),
                                  ),
                                ),
                                Text(
                                  'Qty: ${item['quantity']} × £${item['price']}',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '£${(item['price'] * item['quantity']).toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                )
              : const SizedBox.shrink()),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }

  Widget _buildDeliveryMethods() {
    return Column(
      children: [
        Obx(() => _buildDeliveryOption(
          'Pickup at Pharmacy',
          'Free • Ready in 2 hours',
          Icons.store_outlined,
          '123 King\'s Road, Chelsea, SW3 4PL',
          'Open until 8:00 PM',
          controller.selectedDeliveryMethod.value == 'Pickup',
          () => controller.selectedDeliveryMethod.value = 'Pickup',
          showPaymentOptions: true,
        )),
        SizedBox(height: 16.h),
        Obx(() => _buildDeliveryOption(
          'Ship to My Address',
          '2-3 business days',
          Icons.local_shipping_outlined,
          null,
          null,
          controller.selectedDeliveryMethod.value == 'Shipping',
          () => controller.selectedDeliveryMethod.value = 'Shipping',
          showAddressForm: true,
        )),
      ],
    );
  }

  Widget _buildDeliveryOption(
    String title,
    String subtitle,
    IconData icon,
    String? address,
    String? status,
    bool isSelected,
    VoidCallback onTap, {
    bool showPaymentOptions = false,
    bool showAddressForm = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
          ),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.grey, size: 24.sp),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey,
                        ),
                      ),
                      if (address != null) ...[
                        SizedBox(height: 4.h),
                        Text(
                          address,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                      if (status != null) ...[
                        SizedBox(height: 4.h),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(
                  isSelected ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
            if (isSelected && showPaymentOptions) ...[
              SizedBox(height: 16.h),
              const Divider(),
              SizedBox(height: 16.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Choose Payment for Pickup',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              _buildPaymentOption(
                'Pay Now',
                'Secure payment with Stripe',
                Icons.credit_card_outlined,
                true,
                controller.selectedPickupPayment.value == 'Pay Now',
                () => controller.selectedPickupPayment.value = 'Pay Now',
              ),
              SizedBox(height: 12.h),
              _buildPaymentOption(
                'Pay at Pharmacy',
                'Cash or card when you collect',
                Icons.store_outlined,
                false,
                controller.selectedPickupPayment.value == 'Pay at Pharmacy',
                () => controller.selectedPickupPayment.value = 'Pay at Pharmacy',
              ),
            ],
            if (isSelected && showAddressForm) ...[
              SizedBox(height: 16.h),
              const Divider(),
              SizedBox(height: 16.h),
              Obx(() => controller.hasSavedAddress.value
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Shipping Address',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1E232C),
                              ),
                            ),
                            TextButton(
                              onPressed: controller.showAddAddressBottomSheet,
                              child: Text(
                                'Change',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Text(
                            controller.savedAddress.value ?? '',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xFF1E232C),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 32.h),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: Colors.grey.shade200,
                              style: BorderStyle.solid,
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.home_outlined,
                                  color: AppColors.primary,
                                  size: 24.sp,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                'No delivery address yet',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        CustomButton(
                          text: 'Add Address',
                          onPressed: controller.showAddAddressBottomSheet,
                          backgroundImage: AppAssets.mainButton,
                        ),
                      ],
                    )),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(
    String title,
    String subtitle,
    IconData icon,
    bool isRecommended,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.primary : Colors.grey,
                size: 20.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      if (isRecommended) ...[
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            'Recommended',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscountSection() {
    return Container(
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
                  text: 'Discount Code ',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                TextSpan(
                  text: '(optional)',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: TextField(
                    controller: controller.discountController,
                    decoration: InputDecoration(
                      hintText: 'Enter code',
                      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              InkWell(
                onTap: controller.applyDiscount,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    'Apply',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSummary() {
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => _buildSummaryRow('Subtotal', '£${controller.subtotal.toStringAsFixed(2)}')),
            SizedBox(height: 12.h),
            Obx(() => _buildSummaryRow('VAT (20%)', '£${controller.vat.toStringAsFixed(2)}')),
            SizedBox(height: 12.h),
            Obx(() => _buildSummaryRow(
              'Total', 
              '£${controller.total.toStringAsFixed(2)}',
              isTotal: true,
            )),
            SizedBox(height: 24.h),
            Obx(() => CustomButton(
              text: 'Pay £${controller.total.toStringAsFixed(2)}',
              onPressed: controller.completeOrder,
              backgroundImage: AppAssets.mainButton,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16.sp : 14.sp,
            color: isTotal ? const Color(0xFF1E232C) : Colors.grey,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18.sp : 14.sp,
            color: isTotal ? AppColors.primary : const Color(0xFF1E232C),
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
