import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../widgets/account_created_modal.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // For Splash Screen
    if (Get.currentRoute == AppRoutes.splash) {
      _navigateToNext();
    }
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.offNamed(AppRoutes.onboarding1);
  }

  void login() {
    isLoading.value = true;
    // Simulate login
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.services);
    });
  }

  void signup() {
    isLoading.value = true;
    // Simulate signup
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.toNamed(AppRoutes.otp);
    });
  }

  void verifyOTP() {
    isLoading.value = true;
    // Simulate OTP verification
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      showAccountCreatedModal();
    });
  }

  void forgotPassword() {
    Get.toNamed(AppRoutes.resetPassword);
  }
}
