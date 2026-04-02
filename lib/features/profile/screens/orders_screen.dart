import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../routes/app_routes.dart';

class OrdersScreen extends GetView<ProfileController> {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        leading: const CustomBackButton(),
        title: Text(
          'Orders',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),
            _buildTabFilter(),
            Expanded(
              child: Obx(
                () {
                  if (controller.filteredOrders.isEmpty) {
                    return _buildEmptyState();
                  }
                  return ListView.builder(
                    padding: EdgeInsets.all(24.w),
                    itemCount: controller.filteredOrders.length,
                    itemBuilder: (context, index) {
                      final order = controller.filteredOrders[index];
                      return _buildOrderCard(order);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 60.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'No orders found',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              "You haven't placed any orders yet. Start shopping to see your orders here.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            SizedBox(height: 32.h),
            CustomButton(
              text: 'Go to Store',
              onPressed: () => Get.offAllNamed(AppRoutes.main, arguments: 2), // Index 2 is Store
              gradientColors: const [Color(0xFF2B578E), AppColors.primary],
              width: 200.w,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabFilter() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Obx(
        () => Row(
          children: List.generate(
            controller.orderTabs.length,
            (index) => Expanded(
              child: GestureDetector(
                onTap: () => controller.selectedOrderTab.value = index,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(
                    color: controller.selectedOrderTab.value == index
                        ? AppColors.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  child: Center(
                    child: Text(
                      controller.orderTabs[index],
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: controller.selectedOrderTab.value == index
                            ? Colors.white
                            : Colors.grey[600],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(OrderModel order) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.orderDetails, arguments: order),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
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
                    fontSize: 16.sp,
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
                SizedBox(width: 16.w),
                Text(
                  'Total: £${order.total}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Icons.inventory_2_outlined, size: 16.sp, color: Colors.grey[400]),
                SizedBox(width: 8.w),
                Text(
                  '${order.itemsCount} items',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                ),
                SizedBox(width: 16.w),
                Icon(Icons.location_on_outlined, size: 16.sp, color: Colors.grey[400]),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    order.deliveryType,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.chevron_right, size: 20.sp, color: Colors.grey[300]),
              ],
            ),
          ],
        ),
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
}
