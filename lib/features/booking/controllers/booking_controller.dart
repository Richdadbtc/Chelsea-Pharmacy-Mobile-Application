import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class BookingController extends GetxController {
  final isLoading = false.obs;
  final isTyping = false.obs;

  final conditionsController = TextEditingController();
  final medicationsController = TextEditingController();
  final allergiesController = TextEditingController();

  final selectedService = Rxn<Map<String, dynamic>>();
  final selectedConsultationType = ''.obs;
  final selectedDate = Rxn<DateTime>();
  final selectedTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    conditionsController.addListener(_updateTypingStatus);
    medicationsController.addListener(_updateTypingStatus);
    allergiesController.addListener(_updateTypingStatus);
  }

  @override
  void onClose() {
    conditionsController.dispose();
    medicationsController.dispose();
    allergiesController.dispose();
    super.onClose();
  }

  void _updateTypingStatus() {
    isTyping.value = conditionsController.text.isNotEmpty ||
                    medicationsController.text.isNotEmpty ||
                    allergiesController.text.isNotEmpty;
  }

  final List<Map<String, dynamic>> services = [
    {
      'id': '1',
      'name': 'General Consultation',
      'description': 'Consult with our experienced pharmacists for general health advice.',
      'price': 25.0,
      'duration': '15 mins',
      'image': 'https://placeholder.com/150'
    },
    {
      'id': '2',
      'name': 'Vaccination',
      'description': 'Book your flu shot or other essential vaccinations.',
      'price': 40.0,
      'duration': '20 mins',
      'image': 'https://placeholder.com/150'
    },
    {
      'id': '3',
      'name': 'Health Screening',
      'description': 'Comprehensive health check-up including blood pressure and glucose.',
      'price': 60.0,
      'duration': '30 mins',
      'image': 'https://placeholder.com/150'
    },
  ];

  void selectService(Map<String, dynamic> service) {
    selectedService.value = service;
    Get.toNamed(AppRoutes.serviceDetail);
  }

  void startBooking() {
    Get.toNamed(AppRoutes.questionnaire);
  }

  void submitQuestionnaire() {
    Get.toNamed(AppRoutes.consultationType);
  }

  void selectConsultationType(String type) {
    selectedConsultationType.value = type;
    Get.toNamed(AppRoutes.bookingDateTime);
  }

  void confirmBooking() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.bookingConfirmation);
    });
  }
}
