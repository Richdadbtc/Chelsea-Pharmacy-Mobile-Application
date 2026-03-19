import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';

class PrescriptionController extends GetxController {
  final isLoading = false.obs;
  final selectedSource = ''.obs; // 'NHS' or 'RX'
  final rxCodeController = TextEditingController();
  final uploadedFileName = RxnString();
  final isUploading = false.obs;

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
      uploadedFileName.value = 'prescription_document.pdf';
      Get.snackbar(
        'Success',
        'File uploaded successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
    });
  }

  void submitPrescription() {
    if (selectedSource.value == 'NHS' && uploadedFileName.value == null) {
      Get.snackbar('Error', 'Please upload your NHS prescription document');
      return;
    }
    
    if (selectedSource.value == 'RX') {
      if (rxCodeController.text.isEmpty && uploadedFileName.value == null) {
        Get.snackbar('Error', 'Please enter your RX code or upload a document');
        return;
      }
    }

    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar(
        'Success',
        'Prescription submitted and saved successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
      Get.back(); // Go back to previous screen
    });
  }

  @override
  void onClose() {
    rxCodeController.dispose();
    super.onClose();
  }
}
