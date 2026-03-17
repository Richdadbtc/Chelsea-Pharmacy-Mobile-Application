import 'package:get/get.dart';

class AppointmentController extends GetxController {
  final selectedTab = 0.obs; // 0 for Upcoming, 1 for Past
  
  final selectedRescheduleDate = 0.obs;
  final selectedRescheduleTime = 0.obs;
  
  final isTranscriptVisible = false.obs;
  
  final isCameraOn = true.obs;
  final isMicOn = true.obs;
  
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
      'title': 'Prescription Consultation',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'type': 'Online Consultation',
      'status': 'Rescheduled',
      'startsIn': 'Starts in 3 days',
      'action': 'Join Consultation',
    },
    {
      'title': 'Prescription Consultation',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'location': 'Chelsea Pharmacy',
      'status': 'Awaiting Payment',
      'startsIn': 'Starts in 2 Hours',
      'action': 'View Details',
    },
    {
      'title': 'Prescription Consultation',
      'date': 'Mon, Jan 27',
      'time': '10:00 AM',
      'location': 'Chelsea Pharmacy',
      'status': 'Confirmed',
      'startsIn': 'Starts in 0 Hours',
      'action': 'Join Consultation',
    },
  ].obs;

  final pastAppointments = <Map<String, dynamic>>[
    {
      'title': 'Flu Vaccination',
      'date': 'Fri, Jan 10',
      'time': '02:00 PM',
      'location': 'Chelsea Pharmacy',
      'status': 'Completed',
      'action': 'View Summary',
    },
    {
      'title': 'Health Screening',
      'date': 'Tue, Jan 07',
      'time': '11:00 AM',
      'location': 'Chelsea Pharmacy',
      'status': 'Completed',
      'action': 'View Results',
    },
    {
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
}
