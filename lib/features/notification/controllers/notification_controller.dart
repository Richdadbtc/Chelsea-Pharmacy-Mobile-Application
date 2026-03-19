import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';

class NotificationController extends GetxController {
  final notifications = <Map<String, dynamic>>[
    {
      'id': '1',
      'title': 'Appointment Confirmed',
      'message': 'Your consultation is scheduled for Mon, Jan 27 at 10:00 AM with Dr. Sarah Mitchell.',
      'time': '2:00pm',
      'type': 'appointment',
      'isRead': false,
    },
    {
      'id': '2',
      'title': 'Payment Required',
      'message': 'Payment required to confirm your booking for the consultation on Jan 27.',
      'time': '2:00pm',
      'type': 'payment',
      'isRead': true,
    },
    {
      'id': '3',
      'title': 'Prescription Ready',
      'message': 'Your prescription for Amoxicillin 500mg is ready for collection at Chelsea.',
      'time': '2:00pm',
      'type': 'prescription',
      'isRead': true,
    },
    {
      'id': '4',
      'title': 'Payment Required',
      'message': 'Payment required to confirm your booking for the consultation on Jan 27.',
      'time': '2:00pm',
      'type': 'payment',
      'isRead': true,
    },
    {
      'id': '5',
      'title': 'Payment Required',
      'message': 'Payment required to confirm your booking for the consultation on Jan 27.',
      'time': '2:00pm',
      'type': 'payment',
      'isRead': true,
    },
  ].obs;

  void markAsRead(String id) {
    final index = notifications.indexWhere((n) => n['id'] == id);
    if (index != -1) {
      notifications[index]['isRead'] = true;
      notifications.refresh();
    }
  }

  IconData getIconForType(String type) {
    switch (type) {
      case 'appointment':
        return Icons.calendar_today_outlined;
      case 'payment':
        return Icons.credit_card_outlined;
      case 'prescription':
        return Icons.medication_outlined;
      default:
        return Icons.notifications_none_outlined;
    }
  }

  Color getIconColorForType(String type) {
    switch (type) {
      case 'appointment':
        return const Color(0xFF4A80F0);
      case 'payment':
        return const Color(0xFF9333EA);
      case 'prescription':
        return AppColors.primary;
      default:
        return Colors.grey;
    }
  }

  Color getBgColorForType(String type) {
    switch (type) {
      case 'appointment':
        return const Color(0xFFE7EEFF);
      case 'payment':
        return const Color(0xFFF3E8FF);
      case 'prescription':
        return const Color(0xFFE7F6F6);
      default:
        return Colors.grey.shade100;
    }
  }
}
