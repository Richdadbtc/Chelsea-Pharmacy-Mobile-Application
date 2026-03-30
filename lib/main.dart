import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';
import 'data/services/api_client.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/booking_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize ApiClient and Repositories
  final apiClient = await Get.putAsync(() => ApiClient().init());
  Get.put(AuthRepository(apiClient));
  Get.put(BookingRepository(apiClient));
  
  runApp(const ChelseaPharmacyApp());
}

class ChelseaPharmacyApp extends StatelessWidget {
  const ChelseaPharmacyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // standard design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Chelsea',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          initialRoute: AppRoutes.splash,
          getPages: AppRoutes.routes,
        );
      },
    );
  }
}
