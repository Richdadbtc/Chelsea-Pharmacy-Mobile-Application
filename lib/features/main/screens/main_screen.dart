import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/widgets/custom_bottom_navbar.dart';
import '../controllers/main_controller.dart';
import '../../booking/screens/service_list_screen.dart';
import '../../home/screens/home_screen.dart';

class MainScreen extends GetView<MainController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
        index: controller.currentIndex,
        children: [
          const HomeScreen(),
          const ServiceListScreen(),
          const Center(child: Text('Store Screen Placeholder')),
          const Center(child: Text('Appointment Screen Placeholder')),
          const Center(child: Text('Profile Screen Placeholder')),
        ],
      )),
      bottomNavigationBar: Obx(() => CustomBottomNavBar(
        currentIndex: controller.currentIndex,
        onTap: controller.changeTabIndex,
      )),
    );
  }
}
