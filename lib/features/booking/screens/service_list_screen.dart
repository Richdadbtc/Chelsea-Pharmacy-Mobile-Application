import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/booking_controller.dart';

class ServiceListScreen extends GetView<HomeController> {
  const ServiceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingController = Get.find<BookingController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header: Title
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Text(
                  'Services',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
              ),
            ),

            // Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Obx(() {
                  final hasText = controller.searchQuery.value.isNotEmpty;
                  final isFocused = controller.isServicesSearchFocused.value;
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Focus(
                      onFocusChange: (hasFocus) => controller.isServicesSearchFocused.value = hasFocus,
                      child: TextField(
                        controller: controller.searchController,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search services...',
                          hintStyle: TextStyle(
                            color: AppColors.grey,
                            fontSize: 16.sp,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: isFocused ? AppColors.primary : Colors.grey.shade400,
                            size: 24.sp,
                          ),
                          suffixIcon: hasText
                              ? GestureDetector(
                                  onTap: controller.clearSearch,
                                  child: Container(
                                    margin: EdgeInsets.all(12.w),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF2FA6A8),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.close, color: Colors.white, size: 14.sp),
                                  ),
                                )
                              : null,
                          filled: true,
                          fillColor: Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: const BorderSide(color: AppColors.primary),
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // Category Filters
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 24.h),
                child: SizedBox(
                  height: 45.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      return Obx(() {
                        final isSelected = controller.selectedCategory.value == category;
                        return Padding(
                          padding: EdgeInsets.only(right: 12.w),
                          child: GestureDetector(
                            onTap: () => controller.setCategory(category),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF2FA6A8) : Colors.white,
                                borderRadius: BorderRadius.circular(25.r),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF2FA6A8) : Colors.transparent,
                                ),
                              ),
                              child: Text(
                                category,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : const Color(0xFF1E232C),
                                  fontSize: 14.sp,
                                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        );
                      });
                    },
                  ),
                ),
              ),
            ),

            // Service List
            Obx(() {
              final services = controller.recommendedServices;
              return SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return _buildServiceItem(services[index], bookingController);
                    },
                    childCount: services.length,
                  ),
                ),
              );
            }),
            
            SliverToBoxAdapter(child: SizedBox(height: 24.h)),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceItem(Map<String, dynamic> service, BookingController bookingController) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: RepaintBoundary(
        child: InkWell(
          onTap: () => bookingController.selectService(service),
          borderRadius: BorderRadius.circular(24.r),
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Image.asset(
                    service['image'],
                    height: 100.h,
                    width: 100.w,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 100.h,
                      width: 100.w,
                      color: Colors.grey.shade100,
                      child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 30.sp),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service['title'],
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        service['category'].toString().toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: Colors.grey.shade400,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Row(
                      children: [
                        Text(
                          service['price'],
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2FA6A8),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F6F9),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            service['consultationType'] == 'Both' 
                                ? 'Online & In-person' 
                                : (service['consultationType'] ?? 'Online'),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
