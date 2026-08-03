import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../core/utils/ui_utils.dart';
import '../../appointment/controllers/appointment_controller.dart';

class BookingController extends GetxController {
  final isLoading = false.obs;
  final isQuestionnaireComplete = false.obs;
  final isBookingDetailsComplete = false.obs;
  final isOtpComplete = false.obs;

  final conditionsController = TextEditingController();
  final medicationsController = TextEditingController();
  final allergiesController = TextEditingController();
  final reactionController = TextEditingController();
  
  // New details controllers
  final fullNameController = TextEditingController();
  final bookingEmailController = TextEditingController();
  final bookingPhoneController = TextEditingController();
  final bookingDobController = TextEditingController();
  final additionalInfoController = TextEditingController();
  final bookingOtpController = TextEditingController();

  final hasAllergies = Rxn<bool>();
  final unwellDuration = ''.obs;
  final isPregnant = Rxn<bool>();
  final medicalCondition1 = ''.obs;
  final medicalCondition2 = ''.obs;
  final selectedVaccinePreference = ''.obs;
  final selectedConditions = <String>[].obs;
  final bookingCountdown = 3.obs;
  Timer? _bookingTimer;

  final selectedService = Rxn<Map<String, dynamic>>();
  final selectedConsultationType = ''.obs;
  final selectedDate = Rxn<DateTime>();
  final selectedTime = ''.obs;
  final isGuestFlow = false.obs;
  final paymentMethod = ''.obs;
  final bookingReferenceCode = ''.obs;

  String get qrCodeData => 'CHELSEA_BOOKING:${bookingReferenceCode.value}';

  bool get isSelectedServiceFree {
    final dynamic price = selectedService.value?['price'];
    final parsed = _parsePrice(price);
    return parsed != null && parsed <= 0;
  }

  num? _parsePrice(dynamic price) {
    if (price == null) return null;
    if (price is num) return price;
    final raw = price.toString().trim();
    if (raw.isEmpty) return null;
    final lower = raw.toLowerCase();
    if (lower == 'free') return 0;
    final cleaned = lower.replaceAll('£', '').replaceAll(',', '').trim();
    return num.tryParse(cleaned);
  }

  final List<DateTime> availableDates = List.generate(
    14,
    (index) => DateTime.now().add(Duration(days: index)),
  );

  final List<String> availableTimes = [
    '9:00 AM', '9:30 AM', '10:00 AM', '10:30 AM',
    '11:00 AM', '11:30 AM', '12:00 PM', '12:30 PM',
    '1:00 PM', '1:30 PM', '2:00 PM', '2:30 PM',
    '3:00 PM', '3:30 PM', '4:00 PM', '4:30 PM',
  ];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['bookingSession'] is Map) {
        _restoreBookingSession(Map<String, dynamic>.from(args['bookingSession'] as Map));
      } else if (args['service'] is Map) {
        selectedService.value = Map<String, dynamic>.from(args['service'] as Map);
      }
    }
    conditionsController.addListener(_updateTypingStatus);
    medicationsController.addListener(_updateTypingStatus);
    allergiesController.addListener(_updateTypingStatus);
    reactionController.addListener(_updateTypingStatus);
    
    fullNameController.addListener(_updateTypingStatus);
    bookingEmailController.addListener(_updateTypingStatus);
    bookingPhoneController.addListener(_updateTypingStatus);
    bookingDobController.addListener(_updateTypingStatus);
    bookingOtpController.addListener(_updateTypingStatus);

    // Also listen to Rx variables that affect the questionnaire's completion status
    ever(hasAllergies, (_) => _updateTypingStatus());
    ever(unwellDuration, (_) => _updateTypingStatus());
    ever(isPregnant, (_) => _updateTypingStatus());
    ever(medicalCondition1, (_) => _updateTypingStatus());
    ever(medicalCondition2, (_) => _updateTypingStatus());
    ever(selectedVaccinePreference, (_) => _updateTypingStatus());
    ever(selectedConditions, (_) => _updateTypingStatus());
  }

  @override
  void onClose() {
    _bookingTimer?.cancel();
    // Manual disposal not needed for GetX-managed TextEditingControllers as per project rule 
    // to avoid "used after being disposed" errors during hot reload/navigation.
    super.onClose();
  }

  bool get checkQuestionnaireCompletion {
    return hasAllergies.value != null &&
           reactionController.text.isNotEmpty &&
           unwellDuration.value.isNotEmpty &&
           selectedVaccinePreference.value.isNotEmpty &&
           selectedConditions.isNotEmpty;
  }

  bool get checkBookingDetailsCompletion {
    return fullNameController.text.isNotEmpty &&
           bookingEmailController.text.isNotEmpty &&
           bookingPhoneController.text.isNotEmpty &&
           bookingDobController.text.isNotEmpty;
  }

  bool get checkOtpCompletion {
    return bookingOtpController.text.length == 6;
  }

  void _updateTypingStatus() {
    isQuestionnaireComplete.value = checkQuestionnaireCompletion;
    isBookingDetailsComplete.value = checkBookingDetailsCompletion;
    isOtpComplete.value = checkOtpCompletion;
  }

  final List<Map<String, dynamic>> services = [
    {
      'id': '1',
      'name': 'General Consultation',
      'description': 'Consult with our experienced pharmacists for general health advice.',
      'price': 25.0,
      'duration': '15 mins',
      'image': 'assets/images/flu_vaccination_1.png'
    },
    {
      'id': '2',
      'name': 'Vaccination',
      'description': 'Book your flu shot or other essential vaccinations.',
      'price': 40.0,
      'duration': '20 mins',
      'image': 'assets/images/flu_vaccination_2.png'
    },
    {
      'id': '3',
      'name': 'Health Screening',
      'description': 'Comprehensive health check-up including blood pressure and glucose.',
      'price': 60.0,
      'duration': '30 mins',
      'image': 'assets/images/flu_vaccination_1.png'
    },
    {
      'id': '4',
      'name': 'Travel Clinic',
      'description': 'Expert advice and vaccinations for your upcoming trips abroad.',
      'price': 35.0,
      'duration': '20 mins',
      'image': 'assets/images/flu_vaccination_2.png'
    },
    {
      'id': '5',
      'name': 'Smoking Cessation',
      'description': 'Personalized support plan to help you quit smoking for good.',
      'price': 0.0,
      'duration': '30 mins',
      'image': 'assets/images/flu_vaccination_1.png'
    },
    {
      'id': '6',
      'name': 'Weight Management',
      'description': 'Professional guidance to help you reach and maintain a healthy weight.',
      'price': 20.0,
      'duration': '15 mins',
      'image': 'assets/images/flu_vaccination_2.png'
    },
    {
      'id': '7',
      'name': 'Ear Wax Removal',
      'description': 'Safe and effective microsuction for clear and comfortable hearing.',
      'price': 55.0,
      'duration': '20 mins',
      'image': 'assets/images/flu_vaccination_1.png'
    },
  ];

  void selectService(Map<String, dynamic> service) {
    selectedService.value = service;
    bookingReferenceCode.value = '';
    Get.toNamed(AppRoutes.serviceDetail);
  }

  void startBooking() {
    final authController = Get.find<AuthController>();
    final service = selectedService.value;
    final String consultationType = service?['consultationType']?.toString() ?? 'Both';
    final bool isOnlineOnly = consultationType.toLowerCase() == 'online';
    final bool isInPersonOnly = consultationType.toLowerCase() == 'in-person';

    if (isOnlineOnly && !authController.isLoggedIn.value) {
      UIUtils.showWarning('Sign in required');
      authController.setPostAuthRedirect(
        AppRoutes.questionnaire,
        arguments: {'bookingSession': _buildBookingSession()},
      );
      Get.toNamed(AppRoutes.login);
      return;
    }

    if (isInPersonOnly && !authController.isLoggedIn.value && !isGuestFlow.value) {
      _showAccountPromptModal(allowGuest: true, continueRoute: AppRoutes.questionnaire);
      return;
    }

    if (fullNameController.text.isEmpty && isGuestFlow.value) {
      UIUtils.showWarning('Please complete all required questions');
      return;
    }
    Get.toNamed(AppRoutes.questionnaire);
  }

  void submitQuestionnaire() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      UIUtils.showSuccess('Questionnaire submitted successfully');
      
      final service = selectedService.value;
      final String type = service?['consultationType'] ?? 'Both';

      if (type == 'Online') {
        _handleOnlineFlow();
      } else if (type == 'In-person') {
        _handleInPersonFlow();
      } else {
        // 'Both' or default
        showConsultationTypeSelection();
      }
    });
  }

  void _handleOnlineFlow() {
    final authController = Get.find<AuthController>();
    if (authController.isLoggedIn.value) {
      selectedConsultationType.value = 'Online Video';
      Get.toNamed(AppRoutes.bookingDateTime);
    } else {
      _showAccountPromptModal(allowGuest: false);
    }
  }

  void _handleInPersonFlow() {
    selectedConsultationType.value = 'In-Person';
    final authController = Get.find<AuthController>();
    if (authController.isLoggedIn.value) {
      Get.toNamed(AppRoutes.bookingDateTime);
    } else {
      if (isGuestFlow.value) {
        Get.toNamed(AppRoutes.bookingDateTime);
        return;
      }
      _showAccountPromptModal(allowGuest: true);
    }
  }

  void showConsultationTypeSelection() {
    final authController = Get.find<AuthController>();
    final bool isGuest = !authController.isLoggedIn.value;

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    isGuest 
                        ? 'Book an In-Person appointment' 
                        : 'How would you like your appointment?',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            if (isGuest) ...[
              SizedBox(height: 12.h),
              Text(
                'Guest users can currently only book in-person consultations. Sign in to access video consultations.',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade500,
                  height: 1.4,
                ),
              ),
            ],
            SizedBox(height: 32.h),
            _buildSelectionOption(
              icon: Icons.group_outlined,
              iconColor: AppColors.primary,
              iconBgColor: const Color(0xFFE7F6F6),
              title: 'In-Person',
              subtitle: 'Visit our Pharmacy',
              onTap: () => selectConsultationType('In-Person'),
            ),
            if (!isGuest) ...[
              SizedBox(height: 16.h),
              _buildSelectionOption(
                icon: Icons.videocam_outlined,
                iconColor: AppColors.primary,
                iconBgColor: const Color(0xFFE7EEFF),
                title: 'Online Video',
                subtitle: 'Online Consultation',
                onTap: () => selectConsultationType('Online Video'),
              ),
            ],
            SizedBox(height: 24.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildSelectionOption({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    String? extraSubtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 24.sp),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  if (extraSubtitle != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      extraSubtitle,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade300, size: 20.sp),
          ],
        ),
      ),
    );
  }

  void selectConsultationType(String type) {
    selectedConsultationType.value = type;
    Get.back();
    
    final authController = Get.find<AuthController>();
    
    if (type == 'Online Video') {
      if (authController.isLoggedIn.value) {
        Get.toNamed(AppRoutes.bookingDateTime);
      } else {
        _showAccountPromptModal(allowGuest: false);
      }
    } else {
      if (authController.isLoggedIn.value) {
        Get.toNamed(AppRoutes.bookingDateTime);
      } else {
        if (isGuestFlow.value) {
          Get.toNamed(AppRoutes.bookingDateTime);
        } else {
          _showAccountPromptModal(allowGuest: true);
        }
      }
    }
  }

  void _showAccountPromptModal({required bool allowGuest, String continueRoute = AppRoutes.bookingDateTime}) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              allowGuest ? 'Continue your Booking' : 'Sign in to Chelsea\nPharmacy',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
                height: 1.2,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              allowGuest
                  ? 'In-person consultations can be booked as a guest. You can continue now, or sign in to save your booking and access your account later.'
                  : 'Create an account or sign in to access your orders, prescriptions, payment methods, and more.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade500,
                height: 1.5,
              ),
            ),
            SizedBox(height: 32.h),
            if (allowGuest) ...[
              CustomButton(
                text: 'Continue your Booking',
                onPressed: () {
                  Get.back();
                  isGuestFlow.value = true;
                  Get.toNamed(continueRoute);
                },
                backgroundImage: 'assets/icons/main_button.png',
              ),
              SizedBox(height: 16.h),
            ],
            CustomButton(
              text: allowGuest ? 'Sign In Instead' : 'Sign In',
              onPressed: () {
                Get.back();
                Get.find<AuthController>().setPostAuthRedirect(
                  continueRoute,
                  arguments: {'bookingSession': _buildBookingSession()},
                );
                Get.toNamed(AppRoutes.login);
              },
              backgroundImage: allowGuest ? null : 'assets/icons/main_button.png',
              backgroundColor: allowGuest ? Colors.white : null,
              textColor: allowGuest ? const Color(0xFF2FA6A8) : null,
              borderSide: allowGuest ? const BorderSide(color: Color(0xFF2FA6A8)) : null,
            ),
            SizedBox(height: 16.h),
            CustomButton(
              text: allowGuest ? 'Create an Account' : 'Create an Account',
              onPressed: () {
                Get.back();
                Get.find<AuthController>().setPostAuthRedirect(
                  continueRoute,
                  arguments: {'bookingSession': _buildBookingSession()},
                );
                Get.toNamed(AppRoutes.signup);
              },
              backgroundColor: Colors.white,
              textColor: const Color(0xFF2FA6A8),
              borderSide: const BorderSide(color: Color(0xFF2FA6A8)),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Map<String, dynamic> _buildBookingSession() {
    return {
      'service': selectedService.value,
      'consultationType': selectedConsultationType.value,
      'date': selectedDate.value?.toIso8601String(),
      'time': selectedTime.value,
      'isGuestFlow': isGuestFlow.value,
      'fullName': fullNameController.text,
      'email': bookingEmailController.text,
      'phone': bookingPhoneController.text,
      'dob': bookingDobController.text,
      'additionalInfo': additionalInfoController.text,
      'conditionsText': conditionsController.text,
      'medicationsText': medicationsController.text,
      'allergiesText': allergiesController.text,
      'reactionText': reactionController.text,
      'hasAllergies': hasAllergies.value,
      'unwellDuration': unwellDuration.value,
      'isPregnant': isPregnant.value,
      'medicalCondition1': medicalCondition1.value,
      'medicalCondition2': medicalCondition2.value,
      'selectedVaccinePreference': selectedVaccinePreference.value,
      'selectedConditions': selectedConditions.toList(),
    };
  }

  void _restoreBookingSession(Map<String, dynamic> session) {
    final service = session['service'];
    if (service is Map) {
      selectedService.value = Map<String, dynamic>.from(service);
    }
    selectedConsultationType.value = (session['consultationType'] ?? '').toString();
    final dateRaw = session['date'];
    if (dateRaw is String && dateRaw.isNotEmpty) {
      final parsed = DateTime.tryParse(dateRaw);
      if (parsed != null) {
        selectedDate.value = parsed;
      }
    }
    selectedTime.value = (session['time'] ?? '').toString();
    isGuestFlow.value = session['isGuestFlow'] == true;

    fullNameController.text = (session['fullName'] ?? '').toString();
    bookingEmailController.text = (session['email'] ?? '').toString();
    bookingPhoneController.text = (session['phone'] ?? '').toString();
    bookingDobController.text = (session['dob'] ?? '').toString();
    additionalInfoController.text = (session['additionalInfo'] ?? '').toString();

    conditionsController.text = (session['conditionsText'] ?? '').toString();
    medicationsController.text = (session['medicationsText'] ?? '').toString();
    allergiesController.text = (session['allergiesText'] ?? '').toString();
    reactionController.text = (session['reactionText'] ?? '').toString();

    hasAllergies.value = session['hasAllergies'] as bool?;
    unwellDuration.value = (session['unwellDuration'] ?? '').toString();
    isPregnant.value = session['isPregnant'] as bool?;
    medicalCondition1.value = (session['medicalCondition1'] ?? '').toString();
    medicalCondition2.value = (session['medicalCondition2'] ?? '').toString();
    selectedVaccinePreference.value = (session['selectedVaccinePreference'] ?? '').toString();
    final sc = session['selectedConditions'];
    if (sc is List) {
      selectedConditions.assignAll(sc.map((e) => e.toString()).toList());
    }
    _updateTypingStatus();
  }

  Map<String, dynamic> exportBookingSession() => _buildBookingSession();

  Widget _buildBenefitItem(String text) {
    return Row(
      children: [
        Icon(Icons.check_circle_outline, color: AppColors.primary, size: 22.sp),
        SizedBox(width: 12.w),
        Text(
          text,
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  void confirmBooking() {
    final auth = Get.find<AuthController>();
    if (auth.isLoggedIn.value) {
      isGuestFlow.value = false;
      final user = auth.currentUser.value;
      if (user != null) {
        final fullName = '${user.firstName} ${user.lastName}'.trim();
        if (fullNameController.text.trim().isEmpty && fullName.isNotEmpty) {
          fullNameController.text = fullName;
        }
        if (bookingEmailController.text.trim().isEmpty && user.email.trim().isNotEmpty) {
          bookingEmailController.text = user.email.trim();
        }
        if (bookingPhoneController.text.trim().isEmpty && (user.phone ?? '').trim().isNotEmpty) {
          bookingPhoneController.text = (user.phone ?? '').trim();
        }
        if (bookingDobController.text.trim().isEmpty && (user.dateOfBirth ?? '').trim().isNotEmpty) {
          bookingDobController.text = (user.dateOfBirth ?? '').trim();
        }
      }
      Get.toNamed(AppRoutes.bookingSummary);
      return;
    }
    Get.toNamed(AppRoutes.bookingDetails);
  }

  void submitBookingDetails() {
    if (isGuestFlow.value) {
      startBookingTimer();
      UIUtils.showSuccess('Verification code sent to your email');
      Get.toNamed(AppRoutes.bookingVerification);
    } else {
      Get.toNamed(AppRoutes.bookingSummary);
    }
  }

  void startBookingTimer() {
    bookingCountdown.value = 3;
    _bookingTimer?.cancel();
    _bookingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (bookingCountdown.value > 0) {
        bookingCountdown.value--;
      } else {
        _bookingTimer?.cancel();
      }
    });
  }

  void resendBookingCode() {
    if (bookingCountdown.value == 0) {
      startBookingTimer();
      UIUtils.showSuccess('A new verification code has been sent to your email.');
    }
  }

  void verifyBookingOTP() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      UIUtils.showSuccess('Email verified successfully');
      Get.toNamed(AppRoutes.bookingSummary);
    });
  }

  void showPaymentTypeSelection() {
    final isInPerson = selectedConsultationType.value == 'In-Person';
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Payment type',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            _buildSelectionOption(
              icon: Icons.credit_card_outlined,
              iconColor: AppColors.primary,
              iconBgColor: const Color(0xFFE7F6F6),
              title: 'Pay Now',
              subtitle: 'Pay with your card',
              onTap: () => processPayment('Pay Now'),
            ),
            if (isInPerson) ...[
              SizedBox(height: 16.h),
              _buildSelectionOption(
                icon: Icons.store_outlined,
                iconColor: AppColors.primary,
                iconBgColor: const Color(0xFFE7F6F6),
                title: 'Pay at Pharmacy',
                subtitle: 'Visit our store',
                onTap: () => processPayment('Pay at Pharmacy'),
              ),
            ],
            SizedBox(height: 24.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void processPayment(String method) {
    paymentMethod.value = method;
    Get.back(); // Close bottom sheet
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      _ensureBookingReferenceCode();
      _recordConfirmedAppointment();
      Get.offAllNamed(AppRoutes.bookingConfirmation);
    });
  }

  void bookFromSummary() {
    if (isSelectedServiceFree) {
      paymentMethod.value = 'Free';
      _ensureBookingReferenceCode();
      _recordConfirmedAppointment();
      Get.offAllNamed(AppRoutes.bookingConfirmation);
      return;
    }
    showPaymentTypeSelection();
  }

  void _ensureBookingReferenceCode() {
    if (bookingReferenceCode.value.isNotEmpty) return;
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rng = Random.secure();
    final code = List.generate(8, (_) => chars[rng.nextInt(chars.length)]).join();
    bookingReferenceCode.value = code;
  }

  void _recordConfirmedAppointment() {
    if (!Get.isRegistered<AppointmentController>()) return;
    final service = selectedService.value;
    if (service == null) return;
    final date = selectedDate.value;
    final time = selectedTime.value;
    if (date == null || time.isEmpty) return;

    DateTime? timeOfDay;
    try {
      timeOfDay = DateFormat('h:mm a').parseStrict(time);
    } catch (_) {
      try {
        timeOfDay = DateFormat('hh:mm a').parseStrict(time);
      } catch (_) {
        timeOfDay = null;
      }
    }
    if (timeOfDay == null) return;

    final scheduledAt = DateTime(
      date.year,
      date.month,
      date.day,
      timeOfDay.hour,
      timeOfDay.minute,
    );
    final consultationType = selectedConsultationType.value.toLowerCase();
    final isOnline = consultationType.contains('online');

    Get.find<AppointmentController>().addConfirmedAppointment(
      title: (service['title'] ?? service['name'] ?? 'Consultation').toString(),
      scheduledAt: scheduledAt,
      bookingCode: bookingReferenceCode.value,
      isOnline: isOnline,
    );
  }

  Future<void> selectBookingDob(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      bookingDobController.text = DateFormat('MM/dd/yy').format(picked);
      _updateTypingStatus();
    }
  }
}
