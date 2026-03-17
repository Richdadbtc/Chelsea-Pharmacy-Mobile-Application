import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/constants/app_colors.dart';

class OrderDetailsScreen extends GetView<ProfileController> {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderModel? order = Get.arguments as OrderModel?;
    // Fallback if no order is passed (for development/testing)
    final displayOrder = order ?? controller.orders.firstWhere((o) => o.status == OrderStatus.ready);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Back to Orders',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              _buildOrderHeader(displayOrder),
              SizedBox(height: 16.h),
              _buildTrackingStepper(displayOrder.status),
              SizedBox(height: 16.h),
              _buildOrderItems(),
              SizedBox(height: 16.h),
              _buildPharmacyInfo(),
              SizedBox(height: 16.h),
              _buildOrderSummary(),
              if (displayOrder.status == OrderStatus.processing) ...[
                SizedBox(height: 32.h),
                _buildCancelButton(),
              ],
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderHeader(OrderModel order) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order #${order.id}',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              _buildStatusBadge(order.status),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 16.sp, color: Colors.grey[400]),
              SizedBox(width: 8.w),
              Text(
                order.date,
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(Icons.credit_card, size: 16.sp, color: Colors.grey[400]),
              SizedBox(width: 8.w),
              Text(
                'Visa •••• 4242',
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    String text = '';
    Color color = Colors.grey;
    Color textColor = Colors.white;

    switch (status) {
      case OrderStatus.cancelled:
        text = 'Cancelled';
        color = const Color(0xFFFFEBEE);
        textColor = const Color(0xFFE57373);
        break;
      case OrderStatus.ready:
        text = 'Ready for pickup';
        color = const Color(0xFFE3F2FD);
        textColor = const Color(0xFF64B5F6);
        break;
      case OrderStatus.outForDelivery:
        text = 'Out for Delivery';
        color = const Color(0xFFF3E5F5);
        textColor = const Color(0xFFBA68C8);
        break;
      case OrderStatus.delivered:
        text = 'Delivered';
        color = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF81C784);
        break;
      case OrderStatus.processing:
        text = 'Processing';
        color = const Color(0xFFFFF3E0);
        textColor = const Color(0xFFFFB74D);
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildTrackingStepper(OrderStatus status) {
    // Determine step states based on status
    bool step1Comp = true;
    bool step2Comp = status != OrderStatus.processing && status != OrderStatus.cancelled;
    bool step3Comp = status == OrderStatus.delivered || status == OrderStatus.ready || status == OrderStatus.outForDelivery;

    bool step2Active = status == OrderStatus.processing;
    bool step3Active = status == OrderStatus.ready || status == OrderStatus.outForDelivery;
    bool step4Active = status == OrderStatus.delivered;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStep(label: 'Delivery', isCompleted: step1Comp, isActive: false),
          _buildConnector(isCompleted: step2Comp || step2Active),
          _buildStep(
            label: 'Processing',
            isCompleted: step2Comp,
            isActive: step2Active,
            stepNumber: '2',
          ),
          _buildConnector(isCompleted: step3Comp),
          _buildStep(
            label: 'Ready',
            isCompleted: step3Comp,
            isActive: step3Active,
            stepNumber: '3',
          ),
          _buildConnector(isCompleted: step4Active),
          _buildStep(
            label: 'Delivered',
            isCompleted: false,
            isActive: step4Active,
            stepNumber: '4',
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStep({
    required String label,
    required bool isCompleted,
    required bool isActive,
    String? stepNumber,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Container(
          width: 32.w,
          height: 32.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted
                ? const Color(0xFF4CAF50)
                : (isActive ? AppColors.primary : Colors.grey[100]),
            border: Border.all(
              color: isActive ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
          child: Center(
            child: isCompleted
                ? Icon(Icons.check, color: Colors.white, size: 16.sp)
                : (isLast && !isCompleted
                    ? Icon(Icons.check, color: Colors.grey[300], size: 16.sp)
                    : Text(
                        stepNumber ?? '',
                        style: TextStyle(
                          color: isActive ? Colors.white : Colors.grey[400],
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: isCompleted || isActive ? AppColors.primary : Colors.black,
            fontWeight: isCompleted || isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildConnector({required bool isCompleted}) {
    return Expanded(
      child: Container(
        height: 2.h,
        margin: EdgeInsets.only(bottom: 24.h),
        color: isCompleted ? const Color(0xFF4CAF50) : Colors.grey[200],
      ),
    );
  }

  Widget _buildOrderItems() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Order Items',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2F1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      '4 items',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Icon(Icons.keyboard_arrow_up, color: Colors.grey[400]),
            ],
          ),
          SizedBox(height: 20.h),
          _buildItemRow(),
          SizedBox(height: 16.h),
          _buildItemRow(),
          SizedBox(height: 16.h),
          _buildItemRow(),
        ],
      ),
    );
  }

  Widget _buildItemRow() {
    return Row(
      children: [
        Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            image: const DecorationImage(
              image: AssetImage('assets/images/paracetamol.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Paracetamol 500mg Tablets',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Qty: 2 × £3.99',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        Text(
          '£3.99',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildPharmacyInfo() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.business, color: Colors.grey[400], size: 24.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chelsea Pharmacy',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '123 King\'s Road, Chelsea, SW3 4PL',
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey[400]),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Ready in 2 hours',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', '£12.77'),
          SizedBox(height: 12.h),
          _buildSummaryRow('VAT (20%)', '£2.55'),
          SizedBox(height: 12.h),
          _buildSummaryRow('Shipping', '£2.55'),
          SizedBox(height: 12.h),
          _buildSummaryRow('Discount', '-£2.55'),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                '£2.55',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildCancelButton() {
    return InkWell(
      onTap: () => _showCancelConfirmationDialog(),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.red),
        ),
        child: Center(
          child: Text(
            'Cancel Order',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ),
      ),
    );
  }

  void _showCancelConfirmationDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Cancel Order',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Are you sure you want to cancel this order?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 32.h),
              GestureDetector(
                onTap: () {
                  // Implement cancellation logic
                  Get.back(); // Close dialog
                  Get.back(); // Go back to orders list
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF44336),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      'Confirm Cancellation',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  'Keep Order',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
