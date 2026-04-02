import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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
        backgroundColor: Colors.white,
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
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  _buildDeliveryMethods(),
                  SizedBox(height: 32.h),
                  _buildDiscountSection(),
                  SizedBox(height: 32.h),
                  _buildPriceSummary(),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
          _buildBottomPayButton(),
        ],
      ),
    );
  }

  Widget _buildPriceSummary() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          _buildPriceRow('Subtotal', '£${controller.subtotal.toStringAsFixed(2)}'),
          SizedBox(height: 16.h),
          _buildPriceRow('VAT (20%)', '£${controller.vat.toStringAsFixed(2)}'),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              Text(
                '£${controller.total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2FA6A8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.grey.shade400,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E232C),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomPayButton() {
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
        child: Obx(() => CustomButton(
          text: 'Pay £${controller.total.toStringAsFixed(2)}',
          onPressed: controller.completeOrder,
          gradientColors: const [Color(0xFF2B578E), Color(0xFF2FA6A8)],
        )),
      ),
    );
  }

  Widget _buildStepper() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStep(Icons.local_shipping_outlined, 'Delivery', true),
          _buildStepLine(),
          _buildStep(Icons.credit_card_outlined, 'Payment', false),
          _buildStepLine(),
          _buildStep(Icons.check_circle_outline, 'Confirmation', false),
        ],
      ),
    );
  }

  Widget _buildStep(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFE7F6F6) : const Color(0xFFF4F6F9),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isActive ? const Color(0xFF2FA6A8) : Colors.grey.shade300,
            size: 24.sp,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp, // Slightly reduced to prevent text overflow
            color: isActive ? const Color(0xFF1E232C) : Colors.grey.shade400,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(bottom: 28.h),
        child: Container(
          height: 1.5.h,
          color: Colors.grey.shade200,
        ),
      ),
    );
  }

  Widget _buildOrderItemsSummary() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => controller.isOrderItemsExpanded.toggle(),
            borderRadius: BorderRadius.circular(20.r),
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Order Items',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE7F6F6),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Text(
                          '${controller.cartItems.length} items',
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: const Color(0xFF2FA6A8),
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
                    color: Colors.grey.shade300,
                  )),
                ],
              ),
            ),
          ),
          Obx(() => controller.isOrderItemsExpanded.value
              ? Column(
                  children: [
                    const Divider(height: 1),
                    ...controller.cartItems.map((item) {
                      return Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: Image.asset(
                                item['image'],
                                width: 56.w,
                                height: 56.w,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 56.w,
                                  height: 56.w,
                                  color: Colors.grey.shade100,
                                  child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 24.sp),
                                ),
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF1E232C),
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    'Qty: ${item['quantity']} × £${item['price']}',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '£${(item['price'] * item['quantity']).toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF2FA6A8),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                )
              : const SizedBox.shrink()),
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
          () => controller.selectedDeliveryMethod.value = 
              controller.selectedDeliveryMethod.value == 'Pickup' ? '' : 'Pickup',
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
          () => controller.selectedDeliveryMethod.value = 
              controller.selectedDeliveryMethod.value == 'Shipping' ? '' : 'Shipping',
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
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? const Color(0xFF2FA6A8).withValues(alpha: 0.1) : Colors.transparent,
          ),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F6F9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.grey.shade400, size: 24.sp),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      if (isSelected && address != null) ...[
                        SizedBox(height: 8.h),
                        Text(
                          address,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                      if (isSelected && status != null) ...[
                        SizedBox(height: 4.h),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: const Color(0xFF2FA6A8),
                            fontWeight: FontWeight.bold,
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
              SizedBox(height: 20.h),
              const Divider(height: 1),
              SizedBox(height: 20.h),
              Align(                alignment: Alignment.centerLeft,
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
              SizedBox(height: 20.h),
              const Divider(height: 1),
              SizedBox(height: 20.h),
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
                                  color: const Color(0xFF2FA6A8),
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
                            color: const Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade100),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Delivery Address',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E232C),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        _DashedBorderContainer(
                          radius: 20.r,
                          color: Colors.grey.shade300,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 26.h),
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(14.w),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE7F6F6),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.home_outlined,
                                    color: const Color(0xFF2FA6A8),
                                    size: 26.sp,
                                  ),
                                ),
                                SizedBox(height: 14.h),
                                Text(
                                  'No delivery address yet',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E232C),
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  'Add a delivery address so we can ship your order to you.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    height: 1.35,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                                SizedBox(height: 18.h),
                                SizedBox(
                                  height: 46.h,
                                  width: 200.w,
                                  child: OutlinedButton(
                                    onPressed: controller.showAddAddressBottomSheet,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: const Color(0xFF2FA6A8),
                                      side: const BorderSide(color: Color(0xFF2FA6A8), width: 1.2),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14.r),
                                      ),
                                    ),
                                    child: Text(
                                      'Add Address',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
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
                color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade50,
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
                            color: AppColors.primary.withValues(alpha: 0.1),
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
    return Obx(() {
      final hasCode = controller.isDiscountCodeEntered.value;
      final inactiveBorder = Colors.grey.shade200;
      final activeBorder = AppColors.primary.withValues(alpha: 0.7);
      final buttonGradient = hasCode
          ? const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xFF2B578E),
                AppColors.primary,
              ],
            )
          : LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.grey.shade300,
                Colors.grey.shade400,
              ],
            );

      return Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Discount Code',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  '(optional)',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: TextField(
                      controller: controller.discountController,
                      onChanged: (value) {
                        controller.isDiscountCodeEntered.value = value.trim().isNotEmpty;
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter code',
                        hintStyle: TextStyle(color: Colors.grey.shade300, fontSize: 14.sp),
                        filled: true,
                        fillColor: hasCode ? Colors.white : Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(color: hasCode ? activeBorder : inactiveBorder),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(color: hasCode ? activeBorder : inactiveBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                GestureDetector(
                  onTap: hasCode ? controller.applyDiscount : null,
                  child: Opacity(
                    opacity: hasCode ? 1 : 0.65,
                    child: Container(
                      height: 48.h,
                      padding: EdgeInsets.symmetric(horizontal: 22.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        gradient: buttonGradient,
                      ),
                      child: Center(
                        child: Text(
                          'Apply',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: hasCode ? Colors.white : Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

}

class _DashedBorderContainer extends StatelessWidget {
  final Widget child;
  final double radius;
  final Color color;

  const _DashedBorderContainer({
    required this.child,
    required this.radius,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        radius: radius,
        color: color,
        strokeWidth: 1,
        dashLength: 6,
        dashGap: 6,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final double radius;
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double dashGap;

  const _DashedBorderPainter({
    required this.radius,
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.dashGap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    final path = Path()..addRRect(rrect);

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashLength;
        canvas.drawPath(metric.extractPath(distance, next.clamp(0, metric.length)), paint);
        distance += dashLength + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.radius != radius ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.dashGap != dashGap;
  }
}
