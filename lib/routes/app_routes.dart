import 'package:get/get.dart';

import '../features/appointment/bindings/appointment_binding.dart';
import '../features/appointment/screens/appointment_details_screen.dart';
import '../features/appointment/screens/appointment_screen.dart';
import '../features/appointment/screens/consultation_room_screen.dart';
import '../features/appointment/screens/consultation_waiting_screen.dart';
import '../features/appointment/screens/video_consultation_screen.dart';
import '../features/auth/bindings/auth_binding.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/onboarding_screen_1.dart';
import '../features/auth/screens/otp_verification_screen.dart';
import '../features/auth/screens/password_changed_screen.dart';
import '../features/auth/screens/reset_password_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/booking/bindings/booking_binding.dart';
import '../features/booking/screens/booking_confirmation_screen.dart';
import '../features/booking/screens/booking_details_screen.dart';
import '../features/booking/screens/booking_summary_screen.dart';
import '../features/booking/screens/booking_verification_screen.dart';
import '../features/booking/screens/consultation_type_screen.dart';
import '../features/booking/screens/date_time_booking_screen.dart';
import '../features/booking/screens/medical_questionnaire_screen.dart';
import '../features/booking/screens/dedicated_service_list_screen.dart';
import '../features/booking/screens/service_detail_screen.dart';
import '../features/booking/screens/service_list_screen.dart';
import '../features/home/bindings/home_binding.dart';
import '../features/main/bindings/main_binding.dart';
import '../features/main/screens/main_screen.dart';
import '../features/notification/bindings/notification_binding.dart';
import '../features/notification/screens/notification_screen.dart';
import '../features/profile/bindings/profile_binding.dart';
import '../features/profile/screens/addresses_screen.dart';
import '../features/profile/screens/help_centre_screen.dart';
import '../features/profile/screens/notification_settings_screen.dart';
import '../features/profile/screens/order_details_screen.dart';
import '../features/profile/screens/orders_screen.dart';
import '../features/profile/screens/password_screen.dart';
import '../features/profile/screens/payment_methods_screen.dart';
import '../features/profile/screens/personal_information_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/store/bindings/store_binding.dart';
import '../features/store/screens/cart_screen.dart';
import '../features/store/screens/checkout_screen.dart';
import '../features/store/screens/order_confirmation_screen.dart';
import '../features/store/screens/prescription_details_screen.dart';
import '../features/store/screens/prescription_screen.dart';
import '../features/store/screens/prescription_submitted_screen.dart';
import '../features/store/screens/product_detail_screen.dart';
import '../features/store/screens/standard_product_detail_screen.dart';
import '../features/store/screens/request_product_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding1 = '/onboarding1';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String otp = '/otp';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String passwordChanged = '/password-changed';
  static const String main = '/main';
  static const String notification = '/notification';
  static const String appointment = '/appointment';
  static const String appointmentDetails = '/appointment-details';
  static const String consultationWaiting = '/consultation-waiting';
  static const String consultationRoom = '/consultation-room';
  static const String videoConsultation = '/video-consultation';
  static const String services = '/services';
  static const String dedicatedServices = '/dedicated-services';
  static const String serviceDetail = '/service-detail';
  static const String questionnaire = '/questionnaire';
  static const String consultationType = '/consultation-type';
  static const String bookingDateTime = '/booking-date-time';
  static const String bookingDetails = '/booking-details';
  static const String bookingVerification = '/booking-verification';
  static const String bookingSummary = '/booking-summary';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String productDetail = '/product-detail';
  static const String standardProductDetail = '/standard-product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderConfirmation = '/order-confirmation';
  static const String requestProduct = '/request-product';
  static const String prescription = '/prescription';
  static const String prescriptionSubmitted = '/prescription-submitted';
  static const String prescriptionDetails = '/prescription-details';
  static const String profile = '/profile';
  static const String personalInfo = '/personal-info';
  static const String addresses = '/addresses';
  static const String paymentMethods = '/payment-methods';
  static const String notificationSettings = '/notification-settings';
  static const String helpCentre = '/help-centre';
  static const String password = '/password';
  static const String orders = '/orders';
  static const String orderDetails = '/order-details';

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
      name: passwordChanged,
      page: () => const PasswordChangedScreen(),
    ),
    GetPage(
      name: main,
      page: () => const MainScreen(),
      bindings: [
        MainBinding(),
        HomeBinding(),
        StoreBinding(),
        BookingBinding(),
        AppointmentBinding(),
        NotificationBinding(),
        ProfileBinding(),
      ],
    ),
    GetPage(
      name: profile,
      page: () => const ProfileScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: personalInfo,
      page: () => const PersonalInformationScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: addresses,
      page: () => const AddressesScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: paymentMethods,
      page: () => const PaymentMethodsScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: notificationSettings,
      page: () => const NotificationSettingsScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: helpCentre,
      page: () => const HelpCentreScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: password,
      page: () => const PasswordScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: orders,
      page: () => const OrdersScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: orderDetails,
      page: () => const OrderDetailsScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: notification,
      page: () => const NotificationScreen(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: appointment,
      page: () => const AppointmentScreen(),
      binding: AppointmentBinding(),
    ),
    GetPage(
      name: appointmentDetails,
      page: () => const AppointmentDetailsScreen(),
      binding: AppointmentBinding(),
    ),
    GetPage(
      name: consultationWaiting,
      page: () => const ConsultationWaitingScreen(),
      binding: AppointmentBinding(),
    ),
    GetPage(
      name: consultationRoom,
      page: () => const ConsultationRoomScreen(),
      binding: AppointmentBinding(),
    ),
    GetPage(
      name: videoConsultation,
      page: () => const VideoConsultationScreen(),
      binding: AppointmentBinding(),
    ),
    GetPage(
      name: services,
      page: () => const ServiceListScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: dedicatedServices,
      page: () => const DedicatedServiceListScreen(),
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
      name: bookingDetails,
      page: () => const BookingDetailsScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: bookingVerification,
      page: () => const BookingVerificationScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: bookingSummary,
      page: () => const BookingSummaryScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: bookingConfirmation,
      page: () => const BookingConfirmationScreen(),
      binding: BookingBinding(),
    ),
    GetPage(
      name: productDetail,
      page: () => const ProductDetailScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: standardProductDetail,
      page: () => const StandardProductDetailScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: cart,
      page: () => const CartScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: checkout,
      page: () => const CheckoutScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: orderConfirmation,
      page: () => const OrderConfirmationScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: requestProduct,
      page: () => const RequestProductScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: prescription,
      page: () => const PrescriptionScreen(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: prescriptionSubmitted,
      page: () => const PrescriptionSubmittedScreen(),
    ),
    GetPage(
      name: prescriptionDetails,
      page: () => const PrescriptionDetailsScreen(),
      binding: StoreBinding(),
    ),
  ];
}
