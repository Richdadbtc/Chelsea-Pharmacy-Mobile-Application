import 'package:get/get.dart';
import 'package:intl/intl.dart';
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
  final currentSessionReference = ''.obs;
  final currentAppointment = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      final ref = args['sessionReference'];
      if (ref is String && ref.trim().isNotEmpty) {
        currentSessionReference.value = ref.trim();
      }
      final appt = args['appointment'];
      if (appt is Map) {
        currentAppointment.value = Map<String, dynamic>.from(appt);
      }
    }
  }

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
      'bookingCode': '93JEDH2K9',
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
      'bookingCode': 'KQ8D4L7H',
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
      'bookingCode': '7M2PJ8QF',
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
      'bookingCode': 'M6V2N8R9',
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
      'bookingCode': '9H3Q7K2P',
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
      'bookingCode': 'Q7T3M8K2',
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

  bool canJoinConsultation(Map<String, dynamic> appointment) {
    final type = (appointment['type'] ?? '').toString();
    if (!type.toLowerCase().contains('online')) return false;
    final status = (appointment['status'] ?? '').toString();
    if (status.toLowerCase() == 'cancelled') return false;
    if (status.toLowerCase() == 'completed') return false;

    final scheduledAt = _parseScheduledAt(appointment);
    if (scheduledAt == null) {
      return appointment['canJoin'] == true;
    }

    final now = DateTime.now();
    final joinFrom = scheduledAt.subtract(const Duration(minutes: 10));
    return !now.isBefore(joinFrom);
  }

  Duration? timeUntilJoin(Map<String, dynamic> appointment) {
    final scheduledAt = _parseScheduledAt(appointment);
    if (scheduledAt == null) return null;
    final joinFrom = scheduledAt.subtract(const Duration(minutes: 10));
    final now = DateTime.now();
    final diff = joinFrom.difference(now);
    return diff.isNegative ? Duration.zero : diff;
  }

  void joinConsultation(Map<String, dynamic> appointment) {
    final type = (appointment['type'] ?? '').toString();
    if (!type.toLowerCase().contains('online')) {
      UIUtils.showWarning('This appointment is in-person.');
      return;
    }

    final canJoin = canJoinConsultation(appointment);
    final bookingCode = (appointment['bookingCode'] ?? appointment['referenceCode'] ?? '').toString().trim();
    if (bookingCode.isEmpty) {
      UIUtils.showError('Booking number missing');
      return;
    }

    if (!canJoin) {
      UIUtils.showWarning('Join becomes available 10 minutes before the scheduled time.');
      Get.toNamed(AppRoutes.consultationWaiting, arguments: {
        'appointment': appointment,
        'sessionReference': bookingCode,
      });
      return;
    }

    currentSessionReference.value = bookingCode;
    currentAppointment.value = appointment;
    UIUtils.showSuccess('Connecting to session...');
    Get.toNamed(AppRoutes.videoConsultation, arguments: {
      'appointment': appointment,
      'sessionReference': bookingCode,
    });
  }

  void handleConnectionLost() {
    UIUtils.showWarning('Connection lost. Reconnecting...');
  }

  void endCall() {
    isCallEnded.value = true;
  }

  void addConfirmedAppointment({
    required String title,
    required DateTime scheduledAt,
    required String bookingCode,
    required bool isOnline,
  }) {
    appointments.insert(0, {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': title,
      'doctorName': 'Chelsea Pharmacy',
      'doctorTitle': isOnline ? 'Online Consultation' : 'In-Person',
      'scheduledAt': scheduledAt.toIso8601String(),
      'date': DateFormat('dd MMM yyyy').format(scheduledAt),
      'time': DateFormat('h:mm a').format(scheduledAt),
      'type': isOnline ? 'Online Consultation' : 'In-Person Consultation',
      'status': 'Confirmed',
      'bookingCode': bookingCode,
    });
    appointments.refresh();
  }

  DateTime? _parseScheduledAt(Map<String, dynamic> appointment) {
    final raw = appointment['scheduledAt'];
    if (raw is String && raw.isNotEmpty) {
      final parsed = DateTime.tryParse(raw);
      if (parsed != null) return parsed;
    }
    final dateRaw = appointment['date'];
    final timeRaw = appointment['time'];
    if (dateRaw is! String || timeRaw is! String) return null;
    final date = dateRaw.trim();
    final time = timeRaw.trim();
    if (date.isEmpty || time.isEmpty) return null;

    final now = DateTime.now();
    DateTime? baseDate;
    for (final fmt in [
      DateFormat('dd MMM yyyy'),
      DateFormat('d MMM yyyy'),
      DateFormat('EEE, MMM dd'),
      DateFormat('EEE, MMM d'),
      DateFormat('MMM dd, yyyy'),
    ]) {
      try {
        final parsed = fmt.parseStrict(date);
        if (fmt.pattern?.contains('yyyy') ?? false) {
          baseDate = parsed;
        } else {
          baseDate = DateTime(now.year, parsed.month, parsed.day);
        }
        break;
      } catch (_) {}
    }
    if (baseDate == null) return null;

    DateTime? timeOfDay;
    for (final tf in [
      DateFormat('h:mm a'),
      DateFormat('hh:mm a'),
      DateFormat('HH:mm'),
    ]) {
      try {
        timeOfDay = tf.parseStrict(time);
        break;
      } catch (_) {}
    }
    if (timeOfDay == null) return null;

    return DateTime(
      baseDate.year,
      baseDate.month,
      baseDate.day,
      timeOfDay.hour,
      timeOfDay.minute,
    );
  }
}
