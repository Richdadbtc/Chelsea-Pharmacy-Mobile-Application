import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/home_controller.dart';
import '../../../shared/widgets/appointment_options.dart';
import '../../main/controllers/main_controller.dart' as main_ctrl;
import '../../booking/controllers/booking_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildBanner(),
              _buildCategories(),
              _buildUpcomingAppointments(context),
              _buildRecommendedServices(context),
              _buildPopularServices(context),
              _buildTopServices(context),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome to',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'Chelsea Pharmacy',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.notification),
            child: RepaintBoundary(
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.notifications_none_outlined,
                      size: 26.sp,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: const BoxDecoration(
                        color: Color(0xFF2FA6A8),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '12',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: Obx(() {
        final hasText = controller.searchQuery.value.isNotEmpty;
        final isFocused = controller.isHomeSearchFocused.value;
        return SizedBox(
          height: 56.h,
          child: Focus(
            onFocusChange: (hasFocus) => controller.isHomeSearchFocused.value = hasFocus,
            child: TextField(
              controller: controller.searchController,
              style: TextStyle(
                color: Colors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: 'Search services, products...',
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.grey,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: isFocused ? AppColors.primary : Colors.grey.shade400,
                  size: 22.sp,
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
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Column(
        children: [
          SizedBox(
            height: 160.h,
            child: RepaintBoundary(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.banners.length,
                onPageChanged: (index) => controller.currentBannerIndex.value = index,
                itemBuilder: (context, index) {
                  final banner = controller.banners[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: GestureDetector(
                      onTap: () {
                        final bookingCtrl = Get.find<BookingController>();
                        Map<String, dynamic>? svc;
                        if (controller.recommendedServices.isNotEmpty) {
                          svc = controller.recommendedServices.first;
                        } else if (controller.topServices.isNotEmpty) {
                          svc = controller.topServices.first;
                        } else if (controller.popularServices.isNotEmpty) {
                          svc = controller.popularServices.first;
                        }
                        if (svc != null) {
                          bookingCtrl.selectService(svc);
                        } else {
                          Get.toNamed(AppRoutes.services);
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.r),
                          image: DecorationImage(
                            image: AssetImage(banner['image']),
                            fit: BoxFit.cover,
                            onError: (exception, stackTrace) {},
                          ),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24.r),
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.black.withOpacity(0.4),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(20.w),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.security_outlined, color: Colors.white, size: 14.sp),
                                          SizedBox(width: 6.w),
                                          Text(
                                            banner['tag'],
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 12.h),
                                    Text(
                                      banner['title'],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      banner['subtitle'],
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 13.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(controller.banners.length, (index) {
              final isSelected = controller.currentBannerIndex.value == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                height: 6.h,
                width: isSelected ? 20.w : 6.w,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(3.r),
                ),
              );
            }),
          )),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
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
                child: InkWell(
                  onTap: () => controller.selectedCategory.value = category,
                  borderRadius: BorderRadius.circular(24.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF2FA6A8) : Colors.white,
                      borderRadius: BorderRadius.circular(24.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey.shade600,
                        fontSize: 14.sp,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            });
          },
        ),
      ),
    );
  }

  Widget _buildUpcomingAppointments(BuildContext context) {
    return Obx(() => Column(
      children: [
        _buildSectionHeader(
          'Upcoming Appointments',
          showBadge: true,
          badgeCount: 3,
          onSeeAll: () {
             try {
               Get.find<main_ctrl.MainController>().changeTabIndex(3);
             } catch (e) {
               Get.offAllNamed(AppRoutes.main, arguments: 3);
             }
           },
        ),
        ...controller.upcomingAppointments.map((appointment) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
            child: Container(
              padding: EdgeInsets.all(20.w),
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
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          appointment['title'],
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E232C),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE7EEFF),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          appointment['status'],
                          style: TextStyle(
                            color: const Color(0xFF4A80F0),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () => showAppointmentOptions(context, appointment),
                        child: Icon(Icons.more_vert, color: Colors.grey.shade400, size: 20.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.grey.shade400, size: 18.sp),
                      SizedBox(width: 6.w),
                      Text(
                        appointment['time'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 20.w),
                      Icon(Icons.calendar_today_outlined, color: Colors.grey.shade400, size: 18.sp),
                      SizedBox(width: 6.w),
                      Text(
                        appointment['date'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Icon(Icons.videocam_outlined, color: Colors.grey.shade400, size: 18.sp),
                      SizedBox(width: 6.w),
                      Text(
                        appointment['type'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        appointment['startsIn'],
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  CustomButton(
                    text: 'Join Consultation',
                    onPressed: () => Get.toNamed(AppRoutes.consultationWaiting),
                    backgroundImage: 'assets/icons/main_button.png',
                    height: 52.h,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    ));
  }

  Widget _buildRecommendedServices(BuildContext context) {
    return Column(
      children: [
        _buildSectionHeader(
          'Recommended Services',
          onSeeAll: () => Get.toNamed(
            AppRoutes.dedicatedServices,
            arguments: {
              'title': 'Recommended Services',
              'services': controller.recommendedServices,
            },
          ),
        ),
        Obx(() => SizedBox(
          height: 285.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            itemCount: controller.recommendedServices.length,
            itemBuilder: (context, index) {
              final service = controller.recommendedServices[index];
              return _buildServiceCard(service);
            },
          ),
        )),
      ],
    );
  }

  Widget _buildPopularServices(BuildContext context) {
    return Column(
      children: [
        _buildSectionHeader(
          'Popular Services',
          onSeeAll: () => Get.toNamed(
            AppRoutes.dedicatedServices,
            arguments: {
              'title': 'Popular Services',
              'services': controller.popularServices,
            },
          ),
        ),
        Obx(() => ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          itemCount: controller.popularServices.length,
          itemBuilder: (context, index) {
            final service = controller.popularServices[index];
            return _buildPopularServiceItem(service);
          },
        )),
      ],
    );
  }

  Widget _buildTopServices(BuildContext context) {
    return Column(
      children: [
        _buildSectionHeader(
          'Top Services',
          onSeeAll: () => Get.toNamed(
            AppRoutes.dedicatedServices,
            arguments: {
              'title': 'Top Services',
              'services': controller.topServices,
            },
          ),
        ),
        Obx(() => SizedBox(
          height: 285.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            itemCount: controller.topServices.length,
            itemBuilder: (context, index) {
              final service = controller.topServices[index];
              return _buildServiceCard(service);
            },
          ),
        )),
      ],
    );
  }

  Widget _buildSectionHeader(String title, {bool showBadge = false, int badgeCount = 0, VoidCallback? onSeeAll}) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 12.h),
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                ),
                if (showBadge) ...[
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2FA6A8),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badgeCount.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Row(
                children: [
                  Text(
                    'See All',
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 18.sp),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(Map<String, dynamic> service) {
    return GestureDetector(
      onTap: () => Get.find<BookingController>().selectService(service),
      child: Container(
        width: 220.w,
        margin: EdgeInsets.only(right: 16.w, bottom: 10.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              child: Image.asset(
                service['image'],
                height: 140.h,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 140.h,
                  width: double.infinity,
                  color: Colors.grey.shade100,
                  child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 32.sp),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service['title'],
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
                    service['category'].toString().toUpperCase(),
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.grey.shade400,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 12.h),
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
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F6F9),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          service['consultationType'] == 'Both' 
                              ? 'Both' 
                              : (service['consultationType'] ?? 'Online'),
                          style: TextStyle(
                            fontSize: 10.sp,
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
    );
  }

  Widget _buildPopularServiceItem(Map<String, dynamic> service) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: GestureDetector(
        onTap: () => Get.find<BookingController>().selectService(service),
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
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
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  service['image'],
                  height: 100.h,
                  width: 100.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 100.h,
                    width: 100.w,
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
                      service['title'],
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
                      service['category'].toString().toUpperCase(),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.grey.shade400,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 12.h),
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
                        SizedBox(width: 12.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F6F9),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            service['consultationType'] == 'Both' 
                                ? 'Both' 
                                : (service['consultationType'] ?? 'Online'),
                            style: TextStyle(
                              fontSize: 10.sp,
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
    );
  }
}
