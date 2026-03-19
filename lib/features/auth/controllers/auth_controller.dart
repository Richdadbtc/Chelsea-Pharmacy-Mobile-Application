import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../widgets/account_created_modal.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;
  final isTyping = false.obs;
  final isTermsAccepted = false.obs;
  final countdown = 52.obs;
  final showNewPassword = false.obs;
  final showConfirmPassword = false.obs;
  Timer? _timer;

  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController phoneController;
  late TextEditingController dobController;
  late TextEditingController otpController;
  late TextEditingController forgotEmailController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  @override
  void onInit() {
    super.onInit();
    
    emailController = TextEditingController();
    passwordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    phoneController = TextEditingController();
    dobController = TextEditingController();
    otpController = TextEditingController();
    forgotEmailController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();

    // For Splash Screen
    if (Get.currentRoute == AppRoutes.splash) {
      _navigateToNext();
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startTimer() {
    countdown.value = 52;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        _timer?.cancel();
      }
    });
  }

  void resendCode() {
    if (countdown.value == 0) {
      // Simulate resend code
      startTimer();
      Get.snackbar(
        'Code Resent',
        'A new verification code has been sent to your email.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
    }
  }

  void updateTypingStatus() {
    bool typing = emailController.text.isNotEmpty || 
                  passwordController.text.isNotEmpty ||
                  firstNameController.text.isNotEmpty ||
                  lastNameController.text.isNotEmpty ||
                  phoneController.text.isNotEmpty ||
                  dobController.text.isNotEmpty ||
                  otpController.text.isNotEmpty ||
                  forgotEmailController.text.isNotEmpty ||
                  newPasswordController.text.isNotEmpty ||
                  confirmPasswordController.text.isNotEmpty;
    
    isTyping.value = typing;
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
      Get.offAllNamed(AppRoutes.main);
    });
  }

  void signup() {
    if (!isTermsAccepted.value) {
      Get.snackbar(
        'Error',
        'Please accept the Terms of Service and Privacy Policy',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    isLoading.value = true;
    // Simulate signup
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      startTimer(); // Start OTP timer
      Get.toNamed(AppRoutes.otp);
    });
  }

  void verifyOTP() {
    isLoading.value = true;
    // Simulate OTP verification
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      
      // If we are in the forgot password flow, go to reset password
      // Otherwise (signup flow), show account created modal
      if (Get.previousRoute == AppRoutes.forgotPassword) {
        Get.toNamed(AppRoutes.resetPassword);
      } else {
        showAccountCreatedModal();
      }
    });
  }

  void forgotPassword() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      startTimer();
      Get.toNamed(AppRoutes.otp);
    });
  }

  Future<void> selectDateOfBirth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)), // Default to 18 years ago
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary, // Header background color
              onPrimary: Colors.white, // Header text color
              onSurface: Colors.black, // Body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary, // Button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // Format: DD/MM/YYYY
      dobController.text = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      updateTypingStatus(); // Manually trigger update since text changed programmatically
    }
  }
}
