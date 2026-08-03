import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/encryption_service.dart';
import '../../../routes/app_routes.dart';

class Address {
  final String id;
  final String firstName;
  final String lastName;
  final String addressLine;
  final String city;
  final String postcode;
  final String phoneNumber;
  final String title;

  Address({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.addressLine,
    required this.city,
    required this.postcode,
    required this.phoneNumber,
    required this.title,
  });

  Address copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? addressLine,
    String? city,
    String? postcode,
    String? phoneNumber,
    String? title,
  }) {
    return Address(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      addressLine: addressLine ?? this.addressLine,
      city: city ?? this.city,
      postcode: postcode ?? this.postcode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      title: title ?? this.title,
    );
  }
}

class PaymentMethod {
  final String id;
  final String cardType;
  final String cardNumber;
  final String expiryDate;

  PaymentMethod({
    required this.id,
    required this.cardType,
    required this.cardNumber,
    required this.expiryDate,
  });
}

enum OrderStatus { cancelled, ready, outForDelivery, delivered, processing }

class OrderModel {
  final String id;
  final String date;
  final String total;
  final int itemsCount;
  final OrderStatus status;
  final String deliveryType;

  OrderModel({
    required this.id,
    required this.date,
    required this.total,
    required this.itemsCount,
    required this.status,
    required this.deliveryType,
  });
}

class ProfileController extends GetxController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();
  final AuthController _authController = Get.find<AuthController>();
  final isLoading = false.obs;
  bool _shownEncryptionKeyWarning = false;
  
  // User Profile
  final userName = "Guest".obs;
  final userEmail = "".obs;
  final userProfileImage = "".obs;

  // Form Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dobController = TextEditingController();
  
  // Password Form Controllers
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  
  final isTyping = false.obs;
  final isPasswordTyping = false.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Watch login status and user data
    ever(_authController.isLoggedIn, (_) => _updateUserData());
    ever(_authController.currentUser, (_) => _updateUserData());
    _updateUserData();

    if (_authController.isLoggedIn.value && _authController.currentUser.value == null) {
      refreshProfile();
    }

    firstNameController.addListener(_updateTypingStatus);
    lastNameController.addListener(_updateTypingStatus);
    emailController.addListener(_updateTypingStatus);
    phoneController.addListener(_updateTypingStatus);
    dobController.addListener(_updateTypingStatus);
    
    currentPasswordController.addListener(_updatePasswordTypingStatus);
    newPasswordController.addListener(_updatePasswordTypingStatus);
    confirmPasswordController.addListener(_updatePasswordTypingStatus);
  }

  void _updateUserData() {
    final user = _authController.currentUser.value;
    if (user != null) {
      userName.value = user.fullName;
      userEmail.value = user.email;
      
      // Update form controllers
      firstNameController.text = user.firstName;
      lastNameController.text = user.lastName;
      emailController.text = user.email;
      phoneController.text = user.phone ?? '';
      dobController.text = user.dateOfBirth ?? '';
    } else {
      userName.value = "Guest";
      userEmail.value = "";
      
      // Clear form controllers
      firstNameController.clear();
      lastNameController.clear();
      emailController.clear();
      phoneController.clear();
      dobController.clear();
    }
  }

  Future<void> refreshProfile() async {
    if (!_authController.isLoggedIn.value) return;
    isLoading.value = true;
    try {
      final user = await _authRepository.getProfile();
      isLoading.value = false;
      if (user != null) {
        _authController.currentUser.value = user;
        _authController.isLoggedIn.value = true;
        _updateUserData();
      } else {
        if (!_shownEncryptionKeyWarning && !EncryptionService.hasKey) {
          _shownEncryptionKeyWarning = true;
          UIUtils.showWarning('Profile is encrypted. Configure DATA_ENCRYPTION_KEY to view full details.');
        }
      }
    } catch (e) {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

  void _updateTypingStatus() {
    isTyping.value = firstNameController.text.isNotEmpty ||
        lastNameController.text.isNotEmpty ||
        emailController.text.isNotEmpty ||
        phoneController.text.isNotEmpty ||
        dobController.text.isNotEmpty;
  }

  void _updatePasswordTypingStatus() {
    isPasswordTyping.value = currentPasswordController.text.isNotEmpty &&
        newPasswordController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty;
  }

  void updatePassword() async {
    final currentPassword = currentPasswordController.text.trim();
    final newPassword = newPasswordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (currentPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      UIUtils.showError('Please fill all password fields');
      return;
    }

    if (newPassword != confirmPassword) {
      UIUtils.showError('New passwords do not match');
      return;
    }

    if (newPassword.length < 6) {
      UIUtils.showError('New password must be at least 6 characters');
      return;
    }

    isLoading.value = true;
    try {
      final success = await _authRepository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      isLoading.value = false;
      if (success) {
        UIUtils.showSuccess('Password updated successfully');
        currentPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();
        isPasswordTyping.value = false;
        Get.offAllNamed(AppRoutes.main, arguments: 4);
      } else {
        UIUtils.showError('Failed to update password');
      }
    } catch (e) {
      isLoading.value = false;
      String message = 'Failed to update password. Please check your current password.';
      if (e is DioException) {
        if (e.response?.statusCode == 401) {
          UIUtils.showError('Session expired. Please sign in again.');
          await _authRepository.logout();
          _authController.isLoggedIn.value = false;
          _authController.currentUser.value = null;
          Get.offAllNamed(AppRoutes.login);
          return;
        }
        message = e.response?.data?['message'] ?? message;
      }
      UIUtils.showError(message);
    }
  }

  Future<void> selectDateOfBirth(BuildContext context) async {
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
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dobController.text =
          "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      _updateTypingStatus();
    }
  }

  Future<void> saveProfileChanges() async {
    isLoading.value = true;
    try {
      final updated = await _authRepository.updateProfile(
        firstName: firstNameController.text.trim().isEmpty ? null : firstNameController.text.trim(),
        lastName: lastNameController.text.trim().isEmpty ? null : lastNameController.text.trim(),
        phone: phoneController.text.trim().isEmpty ? null : phoneController.text.trim(),
        dateOfBirth: dobController.text.trim().isEmpty ? null : dobController.text.trim(),
      );

      isLoading.value = false;
      if (updated != null) {
        _authController.currentUser.value = updated;
        _authController.isLoggedIn.value = true;
        _updateUserData();
        UIUtils.showSuccess('Profile updated successfully');
        isTyping.value = false;
        Get.offAllNamed(AppRoutes.main, arguments: 4);
      } else {
        UIUtils.showError('Failed to update profile');
      }
    } catch (e) {
      isLoading.value = false;
      String message = 'Failed to update profile. Please try again.';
      if (e is DioException) {
        if (e.response?.statusCode == 401) {
          UIUtils.showError('Session expired. Please sign in again.');
          await _authRepository.logout();
          _authController.isLoggedIn.value = false;
          _authController.currentUser.value = null;
          Get.offAllNamed(AppRoutes.login);
          return;
        }
        message = e.response?.data?['message'] ?? message;
      }
      UIUtils.showError(message);
    }
  }

  // Addresses
  final addresses = <Address>[
    Address(
      id: '1',
      firstName: 'Ernest',
      lastName: 'Cruz',
      addressLine: 'No 1, new way, London',
      city: 'London',
      postcode: '400010',
      phoneNumber: '+44 5858 895 5',
      title: 'Ernest design',
    ),
    Address(
      id: '2',
      firstName: 'Ernest',
      lastName: 'Cruz',
      addressLine: 'No 1, new way, London',
      city: 'London',
      postcode: '400010',
      phoneNumber: '+44 5858 895 5',
      title: 'Ernest design',
    ),
    Address(
      id: '3',
      firstName: 'Ernest',
      lastName: 'Cruz',
      addressLine: 'No 1, new way, London',
      city: 'London',
      postcode: '400010',
      phoneNumber: '+44 5858 895 5',
      title: 'Ernest design',
    ),
  ].obs;

  // Payment Methods
  final paymentMethods = <PaymentMethod>[
    PaymentMethod(
      id: '1',
      cardType: 'Visa',
      cardNumber: '4242',
      expiryDate: '04/28',
    ),
    PaymentMethod(
      id: '2',
      cardType: 'Mastercard',
      cardNumber: '8888',
      expiryDate: '04/28',
    ),
  ].obs;

  // Notification Settings
  final pushNotifications = true.obs;
  final emailNotifications = true.obs;
  final orderUpdates = false.obs;
  final appointmentReminders = false.obs;

  // Password Visibility
  final showCurrentPassword = false.obs;
  final showNewPassword = false.obs;
  final showConfirmPassword = false.obs;

  // Orders
  final selectedOrderTab = 0.obs;
  final orderTabs = ['All', 'Processing', 'Ready', 'Completed'];

  void logout() {
    Get.find<AuthController>().logout();
  }

  final orders = <OrderModel>[
    OrderModel(
      id: 'CP-104489',
      date: 'Mon, Jan 27',
      total: '234',
      itemsCount: 4,
      status: OrderStatus.cancelled,
      deliveryType: 'Pick at Pharmacy',
    ),
    OrderModel(
      id: 'CP-104489',
      date: 'Mon, Jan 27',
      total: '234',
      itemsCount: 3,
      status: OrderStatus.ready,
      deliveryType: 'Pick at Pharmacy',
    ),
    OrderModel(
      id: 'CP-104489',
      date: 'Mon, Jan 27',
      total: '234',
      itemsCount: 3,
      status: OrderStatus.outForDelivery,
      deliveryType: 'Pick at Pharmacy',
    ),
    OrderModel(
      id: 'CP-104489',
      date: 'Mon, Jan 27',
      total: '234',
      itemsCount: 3,
      status: OrderStatus.delivered,
      deliveryType: 'Pick at Pharmacy',
    ),
    OrderModel(
      id: 'CP-104489',
      date: 'Mon, Jan 27',
      total: '234',
      itemsCount: 3,
      status: OrderStatus.processing,
      deliveryType: 'Pick at Pharmacy',
    ),
  ].obs;

  List<OrderModel> get filteredOrders {
    String tab = orderTabs[selectedOrderTab.value];
    if (tab == 'All') return orders;
    return orders.where((o) {
      if (tab == 'Processing') return o.status == OrderStatus.processing;
      if (tab == 'Ready') return o.status == OrderStatus.ready || o.status == OrderStatus.outForDelivery;
      if (tab == 'Completed') return o.status == OrderStatus.delivered;
      return true;
    }).toList();
  }

  int get processingOrdersCount => orders.where((o) => o.status == OrderStatus.processing).length;

  void addAddress(Address address) {
    addresses.add(address);
    UIUtils.showSuccess('Saved successfully');
  }

  void updateAddress(Address updatedAddress) {
    final index = addresses.indexWhere((a) => a.id == updatedAddress.id);
    if (index != -1) {
      addresses[index] = updatedAddress;
      UIUtils.showSuccess('Updated successfully');
    }
  }

  void removeAddress(String id) {
    addresses.removeWhere((a) => a.id == id);
    UIUtils.showSuccess('Deleted successfully');
  }

  void removePaymentMethod(String id) {
    paymentMethods.removeWhere((p) => p.id == id);
    UIUtils.showSuccess('Deleted successfully');
  }

  void addPaymentMethod(PaymentMethod payment) {
    paymentMethods.add(payment);
    UIUtils.showSuccess('Saved successfully');
  }

  void updateProfile() {
    // Simulate API call
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      UIUtils.showSuccess('Updated successfully');
    });
  }

  void updateOrder() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      UIUtils.showSuccess('Order updated successfully');
    });
  }

  void simulateOrderError() {
    UIUtils.showError('Unable to process your order');
  }

  void simulateGeneralError() {
    UIUtils.showError('Something went wrong');
  }

  void simulateProfileError() {
    UIUtils.showError('Unable to update profile');
  }
}
