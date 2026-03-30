class ApiEndpoints {
  static const String baseUrl = 'https://chelsea-api.onrender.com/api/v1'; 

  // Auth
  static const String signup = '/auth/signup';
  static const String login = '/auth/login';
  static const String verifyEmail = '/auth/verify-email';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyResetOtp = '/auth/verify-reset-otp';
  static const String resetPassword = '/auth/reset-password';
  static const String refreshToken = '/auth/refresh-token';
  static const String profile = '/auth/me/profile';

  // Services
  static const String services = '/services';
  static String serviceById(String id) => '/services/$id';

  // Slots
  static const String slots = '/slots';

  // Bookings
  static const String bookings = '/bookings';
  static const String verifyBookingOtp = '/bookings/verify-otp';
  static String bookingById(String id) => '/bookings/$id';
}
