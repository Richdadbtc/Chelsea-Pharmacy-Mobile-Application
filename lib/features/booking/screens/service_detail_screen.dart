import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/booking_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ServiceDetailScreen extends GetView<BookingController> {
  const ServiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = controller.selectedService.value!;
    return Scaffold(
      appBar: AppBar(
        title: Text(service['name']),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: service['image'],
              width: double.infinity,
              height: 250.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: Colors.grey[200]),
              errorWidget: (context, url, error) => const Icon(Icons.local_pharmacy, color: AppColors.primary, size: 100),
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        service['name'],
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      Text(
                        '\$${service['price']}',
                        style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined, color: AppColors.secondary, size: 20),
                      SizedBox(width: 8.w),
                      Text(
                        'Duration: ${service['duration']}',
                        style: TextStyle(fontSize: 16.sp, color: AppColors.secondary),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'About this Service',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    service['description'],
                    style: TextStyle(fontSize: 16.sp, color: AppColors.secondary, height: 1.5),
                  ),
                  SizedBox(height: 48.h),
                  CustomButton(
                    text: 'Book Consultation',
                    onPressed: controller.startBooking,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
