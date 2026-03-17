import 'package:get/get.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/onboarding_screen_1.dart';
import '../features/auth/screens/onboarding_screen_2.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/otp_verification_screen.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/auth/screens/reset_password_screen.dart';
import '../features/booking/screens/service_list_screen.dart';
import '../features/booking/screens/service_detail_screen.dart';
import '../features/booking/screens/medical_questionnaire_screen.dart';
import '../features/booking/screens/consultation_type_screen.dart';
import '../features/booking/screens/date_time_booking_screen.dart';
import '../features/booking/screens/booking_confirmation_screen.dart';
import '../features/auth/bindings/auth_binding.dart';
import '../features/booking/bindings/booking_binding.dart';

import '../features/main/screens/main_screen.dart';
import '../features/main/bindings/main_binding.dart';
import '../features/home/bindings/home_binding.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding1 = '/onboarding1';
  static const String onboarding2 = '/onboarding2';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String otp = '/otp';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  
  static const String main = '/main';
  static const String services = '/services';
  static const String serviceDetail = '/service-detail';
  static const String questionnaire = '/questionnaire';
  static const String consultationType = '/consultation-type';
  static const String bookingDateTime = '/booking-date-time';
  static const String bookingConfirmation = '/booking-confirmation';

  static final routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
        name: onboarding1,
        page: () => const OnboardingScreen1(),
        binding: AuthBinding(),
      ),
      GetPage(
        name: onboarding2,
        page: () => const OnboardingScreen2(),
        binding: AuthBinding(),
      ),
      GetPage(
        name: login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: signup,
      page: () => const SignupScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: otp,
      page: () => const OTPVerificationScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: forgotPassword,
      page: () => const ForgotPasswordScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: resetPassword,
      page: () => const ResetPasswordScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: main,
      page: () => const MainScreen(),
      bindings: [MainBinding(), HomeBinding(), BookingBinding()],
    ),
    GetPage(
      name: services,
      page: () => const ServiceListScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: serviceDetail,
      page: () => const ServiceDetailScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: questionnaire,
      page: () => const MedicalQuestionnaireScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: consultationType,
      page: () => const ConsultationTypeScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: bookingDateTime,
      page: () => const DateTimeBookingScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: bookingConfirmation,
      page: () => const BookingConfirmationScreen(),
      binding: BookingBinding(),
    ),
  ];
}
