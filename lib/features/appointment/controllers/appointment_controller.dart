import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../core/utils/ui_utils.dart';

class AppointmentController extends GetxController {
  final isLoading = false.obs;
  final isTranscriptVisible = false.obs;
  final isMicOn = true.obs;
  final isCameraOn = true.obs;
  final isCallEnded = false.obs;
  
  // Tab State
  final selectedTab = 0.obs; // 0: Upcoming, 1: Past

  final appointments = <Map<String, dynamic>>[
    {
      'id': '1',
      'title': 'Prescription Consultation',
      'doctorName': 'Dr. Sarah Mitchell',
      'doctorTitle': 'General Pharmacist',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'type': 'Online Consultation',
      'status': 'Rescheduled',
      'startsIn': 'Starts in 3 days',
      'canJoin': true,
    },
    {
      'id': '2',
      'title': 'Prescription Consultation',
      'doctorName': 'Dr. James Wilson',
      'doctorTitle': 'Senior Pharmacist',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'location': 'Chelsea Pharmacy',
      'status': 'Awaiting Payment',
      'startsIn': 'Starts in 2 Hours',
      'canJoin': false,
      'action': 'Booking Details',
    },
    {
      'id': '3',
      'title': 'Prescription Consultation',
      'doctorName': 'Dr. Emily Chen',
      'doctorTitle': 'Clinical Pharmacist',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'location': 'Chelsea Pharmacy',
      'status': 'Confirmed',
      'startsIn': 'Starts in 0 Hours',
      'canJoin': true,
    },
    {
      'id': '4',
      'title': 'Skin Consultation',
      'doctorName': 'Dr. Sarah Mitchell',
      'doctorTitle': 'General Pharmacist',
      'date': '10 Jan 2026',
      'time': '11:00 AM',
      'type': 'Online Consultation',
      'status': 'Completed',
      'action': 'View Summary',
    },
    {
      'id': '5',
      'title': 'Medication Review',
      'doctorName': 'Dr. James Wilson',
      'doctorTitle': 'Senior Pharmacist',
      'date': '05 Jan 2026',
      'time': '04:00 PM',
      'type': 'Online Consultation',
      'status': 'Cancelled',
      'action': 'View Details',
    },
    {
      'id': '6',
      'title': 'Vaccination',
      'doctorName': 'Dr. Emily Chen',
      'doctorTitle': 'Clinical Pharmacist',
      'date': '15 Feb 2026',
      'time': '09:00 AM',
      'location': 'Chelsea Pharmacy',
      'status': 'Confirmed',
      'startsIn': 'Starts in 1 week',
      'canJoin': false,
    },
  ].obs;

  // Filtered appointments
  List<Map<String, dynamic>> get upcomingAppointments => 
      appointments.where((a) => ['Confirmed', 'Rescheduled', 'Awaiting Payment', 'Completed'].contains(a['status'])).toList();
  
  List<Map<String, dynamic>> get pastAppointments => 
      appointments.where((a) => ['Completed', 'Cancelled'].contains(a['status'])).toList();

  // Cancellation State
  final selectedCancellationReason = ''.obs;
  final cancellationReasons = [
    'I have another appointment',
    'I don\'t need this service anymore',
    'The time doesn\'t work for me',
    'Other',
  ];

  // Reschedule State
  final selectedRescheduleDate = 0.obs;
  final selectedRescheduleTime = 0.obs;
  final availableTimes = [
    '09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM',
    '11:00 AM', '11:30 AM', '01:00 PM', '01:30 PM',
    '02:00 PM', '02:30 PM', '03:00 PM', '03:30 PM',
  ];

  final availableDates = [
    {'day': 'Mon', 'date': '18', 'month': 'Jan', 'isAvailable': true},
    {'day': 'Tue', 'date': '19', 'month': 'Jan', 'isAvailable': true},
    {'day': 'Wed', 'date': '20', 'month': 'Jan', 'isAvailable': true},
    {'day': 'Thu', 'date': '21', 'month': 'Jan', 'isAvailable': false},
    {'day': 'Fri', 'date': '22', 'month': 'Jan', 'isAvailable': true},
    {'day': 'Sat', 'date': '23', 'month': 'Jan', 'isAvailable': true},
  ].obs;

  void changeTab(int index) {
    selectedTab.value = index;
  }

  void cancelAppointment(String id) {
    final index = appointments.indexWhere((a) => a['id'] == id);
    if (index != -1) {
      appointments[index]['status'] = 'Cancelled';
      appointments.refresh();
      UIUtils.showSuccess('Appointment cancelled');
    }
  }

  void rescheduleAppointment(String id, String newDate, String newTime) {
    final index = appointments.indexWhere((a) => a['id'] == id);
    if (index != -1) {
      appointments[index]['date'] = newDate;
      appointments[index]['time'] = newTime;
      appointments.refresh();
      UIUtils.showSuccess('Appointment rescheduled');
    }
  }

  void joinConsultation() {
    UIUtils.showWarning('Joining consultation...');
    Future.delayed(const Duration(seconds: 2), () {
      UIUtils.showSuccess('Connecting to session...');
      Future.delayed(const Duration(seconds: 1), () {
        Get.toNamed(AppRoutes.videoConsultation);
      });
    });
  }

  void handleConnectionLost() {
    UIUtils.showWarning('Connection lost. Reconnecting...');
  }

  void endCall() {
    isCallEnded.value = true;
    
    // Simulate saving transcript and record
    UIUtils.showSuccess('Consultation ended');

    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed(AppRoutes.main); // Redirect to main/home
      UIUtils.showSuccess('Consultation record saved successfully.');
    });
  }
}
