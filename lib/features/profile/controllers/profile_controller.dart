import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../core/utils/ui_utils.dart';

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
  final isLoading = false.obs;
  // User Profile
  final userName = "Ernest Cruz".obs;
  final userEmail = "ernest.cruz@example.com".obs;
  final userProfileImage = "".obs; // Set to empty as asset is missing

  // Form Controllers
  final firstNameController = TextEditingController(text: 'Ernest');
  final lastNameController = TextEditingController(text: 'Ben');
  final emailController = TextEditingController(text: 'est@gmail.com');
  final phoneController = TextEditingController(text: '+44 5858 895 5');
  final dobController = TextEditingController(text: '09/2/1992');
  
  // Password Form Controllers
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  
  final isTyping = true.obs; // Default to true since personal info fields are pre-filled
  final isPasswordTyping = false.obs;

  @override
  void onInit() {
    super.onInit();
    firstNameController.addListener(_updateTypingStatus);
    lastNameController.addListener(_updateTypingStatus);
    emailController.addListener(_updateTypingStatus);
    phoneController.addListener(_updateTypingStatus);
    dobController.addListener(_updateTypingStatus);
    
    currentPasswordController.addListener(_updatePasswordTypingStatus);
    newPasswordController.addListener(_updatePasswordTypingStatus);
    confirmPasswordController.addListener(_updatePasswordTypingStatus);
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
    isPasswordTyping.value = currentPasswordController.text.isNotEmpty ||
        newPasswordController.text.isNotEmpty ||
        confirmPasswordController.text.isNotEmpty;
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
