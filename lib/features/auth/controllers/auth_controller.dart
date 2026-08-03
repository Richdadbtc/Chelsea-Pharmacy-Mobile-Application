import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../widgets/account_created_modal.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/models/user_model.dart';
import '../../booking/controllers/booking_controller.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();
  
  final isLoading = false.obs;
  final isTyping = false.obs;
  final isLoginReady = false.obs;
  final isSignupReady = false.obs;
  final isOtpReady = false.obs;
  final isForgotReady = false.obs;
  final isResetPasswordReady = false.obs;
  final isTermsAccepted = false.obs;
  final isLoggedIn = false.obs;
  final countdown = 52.obs;
  final showNewPassword = false.obs;
  final showConfirmPassword = false.obs;
  final showLoginPassword = false.obs;
  final showSignupPassword = false.obs;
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

  final currentUser = Rxn<User>();
  final isResetFlow = false.obs;
  final pendingRoute = RxnString();
  final pendingArguments = Rxn<dynamic>();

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
    } else {
      _checkLoginStatus();
    }

    emailController.addListener(_updateFormStates);
    passwordController.addListener(_updateFormStates);
    firstNameController.addListener(_updateFormStates);
    lastNameController.addListener(_updateFormStates);
    phoneController.addListener(_updateFormStates);
    dobController.addListener(_updateFormStates);
    otpController.addListener(_updateFormStates);
    forgotEmailController.addListener(_updateFormStates);
    newPasswordController.addListener(_updateFormStates);
    confirmPasswordController.addListener(_updateFormStates);
    ever(isTermsAccepted, (_) => _updateFormStates());
    _updateFormStates();
  }

  Future<void> _checkLoginStatus() async {
    final hasToken = await _authRepository.hasToken();
    if (!hasToken) {
      isLoggedIn.value = false;
      currentUser.value = null;
      return;
    }
    isLoggedIn.value = true;
    if (currentUser.value == null) {
      final cached = await _authRepository.getCachedUser();
      if (cached != null) {
        currentUser.value = cached;
      }
    }
    try {
      final user = await _authRepository.getProfile();
      if (user != null) {
        currentUser.value = user;
        isLoggedIn.value = true;
        return;
      }
      isLoggedIn.value = true;
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 401) {
        await _authRepository.logout();
        isLoggedIn.value = false;
        currentUser.value = null;
      } else {
        isLoggedIn.value = true;
      }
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

  void resendCode() async {
    if (countdown.value == 0) {
      if (isLoading.value) return;
      isLoading.value = true;
      try {
        String email = _normalizeEmail(isResetFlow.value ? forgotEmailController.text : emailController.text);

        final bool success = isResetFlow.value
            ? await _authRepository.forgotPassword(email: email)
            : await _authRepository.resendOtp(email: email);

        isLoading.value = false;
        if (success) {
          startTimer();
          UIUtils.showSuccess('A new verification code has been sent to your email.');
        } else {
          UIUtils.showError('Failed to resend verification code');
        }
      } catch (e) {
        isLoading.value = false;
        String message = 'Failed to resend code. Please try again.';
        if (e is DioException) {
          message = e.response?.data?['message'] ?? message;
        }
        if (message.toLowerCase().contains('already verified')) {
          UIUtils.showSuccess('Email already verified. Please sign in.');
          Get.offAllNamed(AppRoutes.login);
          return;
        }
        UIUtils.showError(message);
      }
    }
  }

  void updateTypingStatus() => _updateFormStates();

  void _updateFormStates() {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();
    final forgotEmail = forgotEmailController.text.trim();
    final otp = otpController.text.replaceAll(RegExp(r'[^0-9]'), '').trim();
    final newPassword = newPasswordController.text;
    final confirmPassword = confirmPasswordController.text;

    isLoginReady.value = email.isNotEmpty && password.isNotEmpty;
    isSignupReady.value = firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        isTermsAccepted.value;
    isOtpReady.value = otp.length == 4;
    isForgotReady.value = forgotEmail.isNotEmpty;
    isResetPasswordReady.value = newPassword.isNotEmpty && confirmPassword.isNotEmpty;

    isTyping.value = isLoginReady.value ||
        isSignupReady.value ||
        isOtpReady.value ||
        isForgotReady.value ||
        isResetPasswordReady.value;
  }

  void _navigateToNext() async {
    await Future.wait([
      Future.delayed(const Duration(seconds: 3)),
      _checkLoginStatus(),
    ]);
    if (isLoggedIn.value) {
      Get.offAllNamed(AppRoutes.main);
    } else {
      Get.offAllNamed(AppRoutes.onboarding1);
    }
  }

  String _normalizeEmail(String email) {
    email = email.trim().toLowerCase();
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final local = parts[0];
    final domain = parts[1];

    if (domain == 'gmail.com' || domain == 'googlemail.com') {
      final cleanLocal = local.split('+')[0].replaceAll('.', '');
      return '$cleanLocal@gmail.com';
    }

    return email;
  }

  void signup() async {
    if (!isTermsAccepted.value) {
      UIUtils.showError('Please accept the Terms of Service and Privacy Policy');
      return;
    }
    
    if (emailController.text.isEmpty || 
        passwordController.text.isEmpty ||
        firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty) {
      UIUtils.showError('Please fill in all required fields');
      return;
    }

    isLoading.value = true;
    try {
      isResetFlow.value = false;
      final normalizedEmail = _normalizeEmail(emailController.text);
      if (kDebugMode) {
        print('--- Signup ---');
      }
      
      final success = await _authRepository.signup(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: normalizedEmail,
        password: passwordController.text.trim(),
        phone: phoneController.text.trim(),
        dateOfBirth: dobController.text.trim(),
      );
      if (!success) {
        isLoading.value = false;
        UIUtils.showError('Signup failed. Please try again.');
        return;
      }
      
      isLoading.value = false;
      if (kDebugMode) {
        print('Signup successful');
      }
      startTimer();
      
      // Clear previous OTP to prevent stale data
      otpController.clear();
      
      Get.toNamed(AppRoutes.otp);
    } catch (e) {
      isLoading.value = false;
      String message = 'Signup failed. Please try again.';
      if (e is DioException) {
        if (kDebugMode) {
          print('--- Signup Error ---');
          print('Status: ${e.response?.statusCode}');
        }
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout) {
          UIUtils.showError('Connection timed out. Please check your internet and try again.');
          return;
        }
        if (e.type == DioExceptionType.connectionError || e.response == null) {
          UIUtils.showError('Network error. Please check your connection and try again.');
          return;
        }
        message = e.response?.data?['message'] ?? message;
      }
      UIUtils.showError(message);
    }
  }

  void verifyOTP() async {
    // Prevent double submission if already loading
    if (isLoading.value) return;
    
    final otp = otpController.text.replaceAll(RegExp(r'[^0-9]'), '').trim();
    if (otp.length != 4) {
      UIUtils.showError('Please enter a valid verification code');
      return;
    }

    isLoading.value = true;
    try {
      bool isReset = isResetFlow.value;
      String email = _normalizeEmail(isReset ? forgotEmailController.text : emailController.text);
      final cleanOtp = otp;
      
      if (kDebugMode) {
        print('--- OTP Verify ---');
        print('Flow: ${isReset ? "Reset" : "Signup"}');
      }

      if (isReset) {
        final success = await _authRepository.verifyResetOtp(
          email: email,
          otp: cleanOtp,
        );
        isLoading.value = false;
        if (success) {
          if (kDebugMode) {
            print('Verification success');
          }
          // Clear OTP field for next time
          otpController.clear();
          Get.toNamed(AppRoutes.resetPassword);
        } else {
          UIUtils.showError('Invalid verification code');
        }
      } else {
        final result = await _authRepository.verifyEmail(
          email: email,
          otp: cleanOtp,
          persistTokens: true,
        );

        isLoading.value = false;
        if (kDebugMode) {
          print('Verification success');
        }
        
        // Clear OTP field for next time
        otpController.clear();

        User? user = result['user'] as User?;
        user ??= await _authRepository.getProfile();
        if (user != null) {
          currentUser.value = user;
        }
        isLoggedIn.value = true;

        // Use Future.delayed to allow dialog to show without conflicting with current route transition
        Future.delayed(Duration.zero, () {
           showAccountCreatedModal(isReset: false);
        });
      }
    } catch (e) {
      isLoading.value = false;
      final isReset = isResetFlow.value;
      final email = _normalizeEmail(isReset ? forgotEmailController.text : emailController.text);
      String message = 'Verification failed. Please try again.';
      if (e is DioException) {
        if (kDebugMode) {
          print('--- Verification Error ---');
          print('Status: ${e.response?.statusCode}');
        }
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout) {
          UIUtils.showError('Connection timed out. Please check your internet and try again.');
          return;
        }
        if (e.type == DioExceptionType.connectionError) {
          UIUtils.showError('Network error. Please check your connection and try again.');
          return;
        }
        if (e.response == null) {
          UIUtils.showError('Network error. Please check your connection and try again.');
          return;
        }
        message = e.response?.data?['message'] ?? message;
      } else {
        if (kDebugMode) {
          print('--- Verification Error ---');
          print(e.toString());
        }
      }
      
      // If we somehow get "OTP expired or not found", give a clear message
      if (message.toLowerCase().contains('expired') || message.toLowerCase().contains('not found')) {
        try {
          final bool resent = isReset
              ? await _authRepository.forgotPassword(email: email)
              : await _authRepository.resendOtp(email: email);
          if (resent) {
            startTimer();
            otpController.clear();
            UIUtils.showWarning('Code expired or invalid. A new code has been sent to your email.');
            return;
          }
        } catch (e2) {
          if (e2 is DioException) {
            final resendMessage = e2.response?.data?['message'] ?? '';
            if (resendMessage.toLowerCase().contains('already verified')) {
              UIUtils.showSuccess('Email already verified. Please sign in.');
              Get.offAllNamed(AppRoutes.login);
              return;
            }
          }
        }
        UIUtils.showError('Code has expired or is invalid. Please request a new one.');
      } else if (message.toLowerCase().contains('already verified')) {
        UIUtils.showSuccess('Email already verified. Please sign in.');
        Get.offAllNamed(AppRoutes.login);
      } else {
        UIUtils.showError(message);
      }
    }
  }

  void login() async {
    if (isLoading.value) return;
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      UIUtils.showError('Please enter both email and password');
      return;
    }

    isLoading.value = true;
    try {
      final normalizedEmail = _normalizeEmail(emailController.text);
      final result = await _authRepository.login(
        email: normalizedEmail,
        password: passwordController.text.trim(),
      );
      
      isLoading.value = false;
      if (result['token'] != null) {
        User? user = result['user'] as User?;
        user ??= await _authRepository.getProfile();
        if (user == null) {
          final normalized = _normalizeEmail(emailController.text);
          final displayNamePart = normalized.split('@').isNotEmpty ? normalized.split('@').first : 'User';
          user = User(
            id: '',
            firstName: displayNamePart,
            lastName: '',
            email: normalized,
            role: 'USER',
            authProvider: 'LOCAL',
            status: 'ACTIVE',
            isVerified: true,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          UIUtils.showWarning('Signed in. Loading your profile...');
          Future.delayed(const Duration(seconds: 1), () async {
            try {
              final refreshed = await _authRepository.getProfile();
              if (refreshed != null) {
                currentUser.value = refreshed;
              }
            } catch (_) {}
          });
        }
        currentUser.value = user;
        if (user.id.isNotEmpty) {
          await _authRepository.cacheUser(user);
        }
        isLoggedIn.value = true;
        _goToPendingOrMain();
      }
    } catch (e) {
      isLoading.value = false;
      String message = 'Invalid email or password. Please try again.';
      if (e is DioException) {
        if (kDebugMode) {
          print('--- Login Error ---');
          print('Type: ${e.type}');
          print('Message: ${e.message}');
          print('Status: ${e.response?.statusCode}');
        }
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout) {
          UIUtils.showError('Connection timed out. Please check your internet and try again.');
          return;
        }
        if (e.type == DioExceptionType.connectionError || e.response == null) {
          UIUtils.showError('Network error. Please check your connection and try again.');
          return;
        }
        message = e.response?.data?['message'] ?? message;
      }
      if (message.toLowerCase().contains('verify your email')) {
        UIUtils.showWarning('Please verify your email to continue.');
        isResetFlow.value = false;
        startTimer();
        otpController.clear();
        Get.toNamed(AppRoutes.otp);
        return;
      }
      UIUtils.showError(message);
    }
  }

  void forgotPassword() async {
    if (forgotEmailController.text.isEmpty) {
      UIUtils.showError('Please enter your email address');
      return;
    }

    isLoading.value = true;
    try {
      isResetFlow.value = true;
      bool success = await _authRepository.forgotPassword(email: _normalizeEmail(forgotEmailController.text));
      
      isLoading.value = false;
      if (success) {
        startTimer();
        emailController.text = forgotEmailController.text;
        Get.toNamed(AppRoutes.otp);
      } else {
        UIUtils.showError('Failed to send verification code');
      }
    } catch (e) {
      isLoading.value = false;
      String message = 'Failed to send verification code. Please try again.';
      if (e is DioException) {
        message = e.response?.data?['message'] ?? message;
      }
      UIUtils.showError(message);
    }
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

  void completeAccountCreation() async {
    if (newPasswordController.text.isEmpty || confirmPasswordController.text.isEmpty) {
      UIUtils.showError('Please enter and confirm your password');
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      UIUtils.showError('Passwords do not match');
      return;
    }

    isLoading.value = true;
    try {
      bool isReset = isResetFlow.value;
      String email = _normalizeEmail(isReset ? forgotEmailController.text : emailController.text);
      
      bool success = await _authRepository.resetPassword(
        email: email,
        password: newPasswordController.text.trim(),
      );

      isLoading.value = false;
      if (success) {
        if (!isReset) {
          isLoggedIn.value = true;
        }
        showAccountCreatedModal(isReset: isReset);
      } else {
        UIUtils.showError('Failed to update password');
      }
    } catch (e) {
      isLoading.value = false;
      String message = 'Operation failed. Please try again.';
      if (e is DioException) {
        message = e.response?.data?['message'] ?? message;
      } else {
        if (kDebugMode) {
          print('Account creation completion error: $e');
        }
      }
      UIUtils.showError(message);
    }
  }

  void logout() async {
    await _authRepository.logout();
    isLoggedIn.value = false;
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.login);
  }

  void setPostAuthRedirect(String route, {dynamic arguments}) {
    pendingRoute.value = route;
    pendingArguments.value = arguments;
  }

  void clearPostAuthRedirect() {
    pendingRoute.value = null;
    pendingArguments.value = null;
  }

  void goToDashboardOrPending() {
    _goToPendingOrMain();
  }

  void _goToPendingOrMain() {
    final route = pendingRoute.value;
    if (route != null && route.isNotEmpty) {
      final args = pendingArguments.value;
      clearPostAuthRedirect();
      if (args is Map && args['service'] is Map && Get.isRegistered<BookingController>()) {
        Get.find<BookingController>().selectedService.value = Map<String, dynamic>.from(args['service'] as Map);
      }
      Get.offAllNamed(route, arguments: args);
      return;
    }
    clearPostAuthRedirect();
    Get.offAllNamed(AppRoutes.main);
  }
}
