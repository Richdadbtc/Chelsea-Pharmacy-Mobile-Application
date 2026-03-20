import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/widgets/custom_bottom_navbar.dart';
import '../controllers/main_controller.dart';
import '../../booking/screens/service_list_screen.dart';
import '../../home/screens/home_screen.dart';
import '../../store/screens/store_screen.dart';
import '../../appointment/screens/appointment_screen.dart';
import '../../profile/screens/profile_screen.dart';

class MainScreen extends GetView<MainController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
        index: controller.currentIndex,
        children: const [
          HomeScreen(),
          ServiceListScreen(),
          StoreScreen(),
          AppointmentScreen(),
          ProfileScreen(),
        ],
      )),
      bottomNavigationBar: Obx(() => CustomBottomNavbar(
        currentIndex: controller.currentIndex,
        onTap: controller.changeTabIndex,
      )),
    );
  }
}
