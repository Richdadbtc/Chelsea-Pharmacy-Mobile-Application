import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../core/utils/ui_utils.dart';

class PrescriptionController extends GetxController {
  final isLoading = false.obs;
  final selectedSource = ''.obs; // 'NHS' or 'RX'
  final rxCodeController = TextEditingController();
  final uploadedFileName = RxnString();
  final isUploading = false.obs;

  // Tabs for the Prescription List screen
  final selectedTab = 0.obs; // 0: Pending, 1: Approved, 2: Rejected

  // Mock Prescription Data
  final prescriptions = <Map<String, dynamic>>[
    {
      'id': '1',
      'type': 'NHS',
      'title': 'NHS Prescription',
      'date': '12 Jan 2026',
      'file': 'nhs-prescription.pdf',
      'status': 'Cancelled',
    },
    {
      'id': '2',
      'type': 'NHS',
      'title': 'NHS Prescription',
      'date': '12 Jan 2026',
      'file': 'nhs-prescription.pdf',
      'status': 'Cancelled',
    },
    {
      'id': '3',
      'type': 'RX',
      'title': 'Private (RX)',
      'date': '12 Jan 2026',
      'code': 'Code: RX-2024-789',
      'status': 'Approved',
    },
    {
      'id': '4',
      'type': 'RX',
      'title': 'Private (RX)',
      'date': '12 Jan 2026',
      'file': 'RX-prescription.pdf',
      'status': 'Pending',
    },
    {
      'id': '5',
      'type': 'NHS',
      'title': 'NHS Prescription',
      'date': '12 Jan 2026',
      'file': 'nhs-prescription.pdf',
      'status': 'Pending',
    },
  ].obs;

  List<Map<String, dynamic>> get filteredPrescriptions {
    final status = selectedTab.value == 0 
        ? 'Pending' 
        : selectedTab.value == 1 
            ? 'Approved' 
            : 'Cancelled'; // Using 'Cancelled' for Rejected for now based on image
    return prescriptions.where((p) => p['status'] == status).toList();
  }

  void setSource(String source) {
    selectedSource.value = source;
    // Clear previous state when switching
    uploadedFileName.value = null;
    rxCodeController.clear();
  }

  void simulateUpload() {
    isUploading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isUploading.value = false;
      uploadedFileName.value = 'Prescription_${selectedSource.value.toLowerCase()}.pdf';
      UIUtils.showSuccess('Prescription uploaded');
    });
  }

  void clearUploadedFile() {
    uploadedFileName.value = null;
  }

  void submitPrescription() {
    if (selectedSource.value == 'NHS' && uploadedFileName.value == null) {
      UIUtils.showError('Please upload a valid document');
      return;
    }
    
    if (selectedSource.value == 'RX' && (rxCodeController.text.isEmpty && uploadedFileName.value == null)) {
      UIUtils.showError('Please enter a prescription code or upload a file');
      return;
    }

    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      UIUtils.showSuccess('Prescription submitted');
      // Navigate to Prescription Submitted Screen
      Get.offNamed(AppRoutes.prescriptionSubmitted);
    });
  }

  void updatePrescription() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      UIUtils.showSuccess('Prescription updated');
      Get.back();
    });
  }

  @override
  void onClose() {
    rxCodeController.dispose();
    super.onClose();
  }
}
