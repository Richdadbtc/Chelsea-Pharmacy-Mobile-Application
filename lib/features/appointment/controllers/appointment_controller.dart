import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class AppointmentController extends GetxController {
  final selectedTab = 0.obs; // 0 for Upcoming, 1 for Past
  
  final selectedRescheduleDate = 0.obs;
  final selectedRescheduleTime = 0.obs;
  
  final isTranscriptVisible = false.obs;
  
  final isCameraOn = true.obs;
  final isMicOn = true.obs;
  final isCallEnded = false.obs;
  
  final selectedCancellationReason = ''.obs;

  final cancellationReasons = [
    'Feeling better',
    'Wrong Booking',
    'Scheduling conflict',
    'Others',
  ];

  final availableDates = [
    {'day': 'Mon', 'date': '28', 'month': 'Feb'},
    {'day': 'Mon', 'date': '28', 'month': 'Feb'},
    {'day': 'Wed', 'date': '1', 'month': 'Mar'},
    {'day': 'Thu', 'date': '2', 'month': 'Mar', 'isAvailable': false},
    {'day': 'Fri', 'date': '3', 'month': 'Mar'},
  ];

  final availableTimes = [
    '9:00 AM', '9:00 AM', '9:00 AM', '9:00 AM',
    '9:00 AM', '9:00 AM', '9:00 AM', '9:00 AM',
    '9:00 AM', '9:00 AM', '9:00 AM', '9:00 AM',
    '9:00 AM', '9:00 AM', '9:00 AM', '9:00 AM',
  ];

  final upcomingAppointments = <Map<String, dynamic>>[
    {
      'id': '1',
      'title': 'Prescription Consultation',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'type': 'Online Consultation',
      'status': 'Rescheduled',
      'startsIn': 'Starts in 3 days',
      'action': 'Join Consultation',
      'canJoin': false,
    },
    {
      'id': '2',
      'title': 'Prescription Consultation',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'location': 'Chelsea',
      'status': 'Awaiting Payment',
      'startsIn': 'Starts in 2 Hours',
      'action': 'View Details',
      'canJoin': false,
    },
    {
      'id': '3',
      'title': 'Prescription Consultation',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'location': 'Chelsea',
      'status': 'Confirmed',
      'startsIn': 'Starts in 0 Hours',
      'action': 'Join Consultation',
      'canJoin': true, // Mocking that this appointment is ready to join
    },
  ].obs;

  final pastAppointments = <Map<String, dynamic>>[
    {
      'id': '4',
      'title': 'Flu Vaccination',
      'date': 'Fri, Jan 10',
      'time': '02:00 PM',
      'location': 'Chelsea',
      'status': 'Completed',
      'action': 'View Summary',
    },
    {
      'id': '5',
      'title': 'Health Screening',
      'date': 'Tue, Jan 07',
      'time': '11:00 AM',
      'location': 'Chelsea',
      'status': 'Completed',
      'action': 'View Results',
    },
    {
      'id': '6',
      'title': 'General Consultation',
      'date': 'Thu, Jan 02',
      'time': '09:30 AM',
      'type': 'Online Consultation',
      'status': 'Completed',
      'action': 'View Summary',
    },
  ].obs;

  void changeTab(int index) {
    selectedTab.value = index;
  }

  void joinConsultation(Map<String, dynamic> appointment) {
    Get.toNamed(AppRoutes.videoConsultation, arguments: appointment);
  }

  void endCall() {
    isCallEnded.value = true;
    
    // Simulate saving transcript and record
    Get.snackbar(
      'Call Ended',
      'Saving consultation transcript and medical records...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primary,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );

    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(AppRoutes.main); // Redirect to main/home
      Get.snackbar(
        'Success',
        'Consultation record saved successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    });
  }
}
