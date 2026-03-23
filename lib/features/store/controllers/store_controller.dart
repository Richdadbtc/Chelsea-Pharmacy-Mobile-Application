import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../core/utils/ui_utils.dart';

class StoreController extends GetxController {
  final isLoading = false.obs;
  final cartCount = 0.obs;
  final selectedCategory = 'All'.obs;

  // Search State
  final searchQuery = ''.obs;
  late TextEditingController searchController;
  final filteredProducts = <Map<String, dynamic>>[].obs;

  // Mock Products
  final List<Map<String, dynamic>> allProducts = [
    {
      'id': '1',
      'name': 'Paracetamol 500mg Tablets',
      'category': 'Pain Relief',
      'price': 234.00,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Effective pain relief for headaches and more.',
      'requiresPrescription': true,
    },
    {
      'id': '2',
      'name': 'Ibuprofen 400mg Tablets',
      'category': 'Vacinations',
      'price': 3.99,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Effective pain relief for headaches, toothaches, and fever reduction.',
      'requiresPrescription': false,
    },
    {
      'id': '3',
      'name': 'Vitamin C 1000mg',
      'category': 'Vitamins',
      'price': 8.50,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Support your immune system with Vitamin C.',
      'requiresPrescription': false,
    },
    {
      'id': '4',
      'name': 'Amoxicillin 500mg Capsules',
      'category': 'Antibiotics',
      'price': 15.99,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Broad-spectrum antibiotic for bacterial infections.',
      'requiresPrescription': true,
    },
    {
      'id': '5',
      'name': 'Ventolin Evohaler',
      'category': 'Asthma',
      'price': 9.50,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Relief for asthma and breathing difficulties.',
      'requiresPrescription': true,
    },
    {
      'id': '6',
      'name': 'Loratadine 10mg Tablets',
      'category': 'Allergy',
      'price': 5.49,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Non-drowsy relief from hayfever and allergies.',
      'requiresPrescription': false,
    },
    {
      'id': '7',
      'name': 'Omega-3 Fish Oil 1000mg',
      'category': 'Vitamins',
      'price': 12.00,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Supports heart, brain, and eye health.',
      'requiresPrescription': false,
    },
    {
      'id': '8',
      'name': 'Metformin 500mg Tablets',
      'category': 'Diabetes',
      'price': 10.25,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Helps control blood sugar levels in type 2 diabetes.',
      'requiresPrescription': true,
    },
    {
      'id': '9',
      'name': 'Multivitamin Gummies',
      'category': 'Vitamins',
      'price': 14.99,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Delicious gummies packed with essential vitamins for daily health.',
      'requiresPrescription': false,
    },
    {
      'id': '10',
      'name': 'Antiseptic Cream 30g',
      'category': 'First Aid',
      'price': 4.50,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Helps prevent infection in minor cuts, scrapes and burns.',
      'requiresPrescription': false,
    },
    {
      'id': '11',
      'name': 'Digital Thermometer',
      'category': 'Medical Devices',
      'price': 12.99,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Fast and accurate temperature reading for the whole family.',
      'requiresPrescription': false,
    },
    {
      'id': '12',
      'name': 'Cough Syrup 200ml',
      'category': 'Cough & Cold',
      'price': 7.25,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Soothing relief for dry and tickly coughs.',
      'requiresPrescription': false,
    },
    {
      'id': '13',
      'name': 'Eye Drops 10ml',
      'category': 'Eye Care',
      'price': 6.99,
      'image': 'assets/images/flu_vaccination_1.png',
      'description': 'Relief for dry, tired and irritated eyes.',
      'requiresPrescription': false,
    },
    {
      'id': '14',
      'name': 'Blood Pressure Monitor',
      'category': 'Medical Devices',
      'price': 45.00,
      'image': 'assets/images/flu_vaccination_2.png',
      'description': 'Easy to use upper arm blood pressure monitor for home use.',
      'requiresPrescription': false,
    },
  ];

  final List<String> categories = [
    'All',
    'Pain Relief',
    'Vitamins',
    'Allergy',
    'Antibiotics',
    'Asthma',
    'Diabetes',
    'Wellness',
  ];

  // Request Product State
  final requestProductNameController = TextEditingController();
  final requestDescriptionController = TextEditingController();
  final isRequestTyping = false.obs;

  // Prescription State
  final prescriptionCodeController = TextEditingController();
  final isPrescriptionCodeEntered = false.obs;

  // Product Detail State
  final selectedProduct = Rxn<Map<String, dynamic>>();
  final quantity = 1.obs;
  final selectedIntakeType = ''.obs;
  final hasUploadedPrescription = false.obs;
  final selectedPrescriptionType = ''.obs;
  final isFileSelected = false.obs;

  // Cart State
  final cartItems = <Map<String, dynamic>>[].obs;
  
  // Checkout State
  final selectedDeliveryMethod = ''.obs; // Initially empty to keep both closed
  final selectedPickupPayment = 'Pay Now'.obs; // 'Pay Now' or 'Pay at Pharmacy'
  final discountController = TextEditingController();
  final isOrderItemsExpanded = true.obs; // Initially expanded as requested

  // Last Order Summary (for confirmation screen)
  final lastOrderItems = <Map<String, dynamic>>[].obs;
  final lastOrderSubtotal = 0.0.obs;
  final lastOrderVat = 0.0.obs;
  final lastOrderTotal = 0.0.obs;

  // Shipping Address State
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final postcodeController = TextEditingController();
  final hasSavedAddress = false.obs;
  final savedAddress = RxnString();

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();
    
    // Initial products
    filteredProducts.assignAll(allProducts);

    // Search listener
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      _filterProducts();
    });

    // Request product listener
    requestProductNameController.addListener(() {
      isRequestTyping.value = requestProductNameController.text.isNotEmpty;
    });

    // Prescription code listener
    prescriptionCodeController.addListener(() {
      isPrescriptionCodeEntered.value = prescriptionCodeController.text.isNotEmpty;
    });

    // Initialize with more items for the UI demo as seen in the image
    cartItems.addAll([
      {
        'name': 'Paracetamol 500mg Tablets',
        'price': 3.99,
        'quantity': 2,
        'image': 'assets/images/flu_vaccination_1.png',
      },
      {
        'name': 'Paracetamol 500mg Tablets',
        'price': 3.99,
        'quantity': 2,
        'image': 'assets/images/flu_vaccination_1.png',
      },
      {
        'name': 'Paracetamol 500mg Tablets',
        'price': 3.99,
        'quantity': 2,
        'image': 'assets/images/flu_vaccination_1.png',
      },
    ]);
    _updateCartCount();
  }

  @override
  void onClose() {
    // Note: Manual disposal of TextEditingControllers in GetX onClose can cause 
    // "Used after being disposed" errors during widget tree teardown or hot reload.
    // GetX handles the lifecycle of the controller instance itself.
    super.onClose();
  }

  void _filterProducts() {
    final query = searchQuery.value.toLowerCase();
    final category = selectedCategory.value;

    filteredProducts.assignAll(allProducts.where((product) {
      final matchesQuery = product['name'].toString().toLowerCase().contains(query);
      final matchesCategory = category == 'All' || product['category'] == category;
      return matchesQuery && matchesCategory;
    }).toList());
  }

  void setCategory(String category) {
    selectedCategory.value = category;
    _filterProducts();
  }

  void clearSearch() {
    searchController.clear();
  }

  void submitProductRequest() {
    if (requestProductNameController.text.isEmpty) {
      UIUtils.showError('Please enter a product name');
      return;
    }

    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.back(); // Close Request screen
      
      UIUtils.showSuccess('Your request has been sent');
      
      // Clear controllers
      requestProductNameController.clear();
      requestDescriptionController.clear();
    });
  }

  double get subtotal => cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));
  double get vat => subtotal * 0.20;
  double get total => subtotal + vat;

  void simulatePaymentError() {
    UIUtils.showError('Payment failed. Please try again');
  }

  void simulateProcessingError() {
    UIUtils.showError('Unable to process your payment');
  }

  void completeOrder() {
    // Capture order summary for the confirmation screen
    lastOrderItems.assignAll(cartItems);
    lastOrderSubtotal.value = subtotal;
    lastOrderVat.value = vat;
    lastOrderTotal.value = total;

    // Simulate payment processing
    UIUtils.showProcessing('Processing your payment...');
    
    Future.delayed(const Duration(seconds: 2), () {
      UIUtils.showSuccess('Payment successful');
      
      // Navigate to confirmation screen
      Get.toNamed(AppRoutes.orderConfirmation);
      
      // Clear cart after order is placed
      cartItems.clear();
      _updateCartCount();
    });
  }

  void showAddAddressBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add Delivery Address',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: _buildAddressFieldInModal('First name', 'Enter first name', firstNameController),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildAddressFieldInModal('Last name', 'Enter last name', lastNameController),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildAddressFieldInModal('Address Line', 'Enter your address', addressController),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: _buildAddressFieldInModal('City', 'Enter your city', cityController),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildAddressFieldInModal('Postcode', 'Enter postcode', postcodeController),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildAddressFieldInModal('Phone number', 'Enter phone number', phoneController, keyboardType: TextInputType.phone),
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Save Address',
                onPressed: () {
                  if (firstNameController.text.isNotEmpty && addressController.text.isNotEmpty) {
                    savedAddress.value = '${firstNameController.text} ${lastNameController.text}\n${addressController.text}, ${cityController.text}, ${postcodeController.text}';
                    hasSavedAddress.value = true;
                    Get.back();
                  }
                },
                backgroundImage: 'assets/icons/main_button.png',
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildAddressFieldInModal(String label, String hint, TextEditingController controller, {TextInputType? keyboardType}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E232C),
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.shade100), // Lighter border as in image
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: TextStyle(fontSize: 14.sp, color: const Color(0xFF1E232C)),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade300, fontSize: 14.sp), // Lighter hint
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 12.h),
            ),
          ),
        ),
      ],
    );
  }

  void _updateCartCount() {
    cartCount.value = cartItems.fold(0, (sum, item) => sum + (item['quantity'] as int));
  }

  void incrementCartItemQuantity(int index) {
    cartItems[index]['quantity']++;
    cartItems.refresh();
    _updateCartCount();
    UIUtils.showSuccess('Cart updated successfully');
  }

  void decrementCartItemQuantity(int index) {
    if (cartItems[index]['quantity'] > 1) {
      cartItems[index]['quantity']--;
      cartItems.refresh();
      _updateCartCount();
      UIUtils.showSuccess('Cart updated successfully');
    }
  }

  void removeCartItem(int index) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Remove Item',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Are you sure you want to remove this item from your cart?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 32.h),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomButton(
                      text: 'Remove',
                      onPressed: () {
                        cartItems.removeAt(index);
                        _updateCartCount();
                        Get.back();
                      },
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void selectProduct(Map<String, dynamic> product) {
    selectedProduct.value = product;
    quantity.value = 1;
    selectedIntakeType.value = '';
    hasUploadedPrescription.value = false;
    
    if (product['requiresPrescription'] == true) {
      Get.toNamed(AppRoutes.productDetail);
    } else {
      Get.toNamed(AppRoutes.standardProductDetail);
    }
  }

  void updateQuantity(bool increment) {
    if (increment) {
      quantity.value++;
    } else {
      if (quantity.value > 1) {
        quantity.value--;
      }
    }
  }

  void uploadPrescription() {
    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      hasUploadedPrescription.value = true;
      Get.back(); // Close upload modal
      UIUtils.showSuccess('Prescription uploaded successfully');
      
      // Clear prescription state
      prescriptionCodeController.clear();
      isFileSelected.value = false;
    });
  }

  void showUploadPrescriptionModal(String type) {
    selectedPrescriptionType.value = type;
    isFileSelected.value = false;
    prescriptionCodeController.clear();
    
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Upload $type Prescription',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                    ),
                  ),
                ],
              ),
              const Divider(),
              if (type == 'Private') ...[
                SizedBox(height: 24.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Prescription Code',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: TextField(
                    controller: prescriptionCodeController,
                    decoration: InputDecoration(
                      hintText: 'Enter Prescription Code',
                      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16.w),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        'or choose file',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
              ],
              SizedBox(height: 24.h),
              Obx(() => InkWell(
                onTap: () => isFileSelected.value = true,
                borderRadius: BorderRadius.circular(16.r),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: isFileSelected.value 
                        ? AppColors.primary.withOpacity(0.05) 
                        : const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isFileSelected.value ? AppColors.primary : Colors.transparent,
                      width: 1.w,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          isFileSelected.value ? Icons.check_circle : Icons.image_outlined,
                          color: isFileSelected.value ? AppColors.primary : Colors.black,
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isFileSelected.value 
                                  ? 'Prescription_rx.pdf' 
                                  : 'Choose from files',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1E232C),
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              isFileSelected.value 
                                  ? 'Document uploaded · Ready to submit' 
                                  : 'Upload ${selectedPrescriptionType.value == 'Private' ? 'RX' : 'NHS'} prescription',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isFileSelected.value)
                        IconButton(
                          onPressed: () => isFileSelected.value = false,
                          icon: Container(
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.close, size: 14.sp, color: Colors.grey),
                          ),
                        )
                      else
                        Icon(Icons.chevron_right, color: Colors.grey.shade400),
                    ],
                  ),
                ),
              )),
              SizedBox(height: 32.h),
              Obx(() {
                final bool isReady = isFileSelected.value || isPrescriptionCodeEntered.value;
                return CustomButton(
                  text: 'Confirm Prescription',
                  onPressed: isReady ? uploadPrescription : () {},
                  isActive: isReady,
                );
              }),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void showPrescriptionTypeSelection() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Add Prescription',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            const Divider(),
            SizedBox(height: 24.h),
            _buildPrescriptionOption(
              title: 'NHS Prescription',
              subtitle: 'Provided by your GP or NHS service',
              iconText: 'NHS',
              iconColor: const Color(0xFF005EB8), // NHS Blue
              onTap: () {
                Get.back();
                showUploadPrescriptionModal('NHS');
              },
            ),
            SizedBox(height: 16.h),
            _buildPrescriptionOption(
              title: 'Private Prescription',
              subtitle: 'From a private doctor or specialist',
              iconText: 'RX',
              iconColor: AppColors.primary,
              onTap: () {
                Get.back();
                showUploadPrescriptionModal('Private');
              },
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildPrescriptionOption({
    required String title,
    required String subtitle,
    required String iconText,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: iconColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  iconText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  void incrementQuantity() => quantity.value++;
  void decrementQuantity() {
    if (quantity.value > 1) quantity.value--;
  }

  void showIntakeSelection() {
    final List<String> options = [
      'Oral tablets',
      'Oral tablets ', // Adding variations for mock UI
      'Oral tablets  ',
      'Oral tablets   ',
    ];

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'How do you want to take the medicine?',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E232C),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 20.sp, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            const Divider(),
            SizedBox(height: 24.h),
            Column(
              children: options.map((option) {
                return Obx(() {
                  final isSelected = selectedIntakeType.value == option;
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: InkWell(
                      onTap: () {
                        selectedIntakeType.value = option;
                        Get.back();
                      },
                      borderRadius: BorderRadius.circular(12.r),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              option.trim(),
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF1E232C),
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check_circle,
                                color: Colors.black,
                                size: 20.sp,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                });
              }).toList(),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void addToCart() {
    final authController = Get.find<AuthController>();
    if (!authController.isLoggedIn.value) {
      Get.toNamed(AppRoutes.login);
      UIUtils.showWarning('Please login to add products to your cart');
      return;
    }

    if (selectedProduct.value != null) {
      // Check if product is already in cart
      final index = cartItems.indexWhere((item) => item['name'] == selectedProduct.value!['name']);
      
      if (index != -1) {
        cartItems[index]['quantity'] += quantity.value;
        cartItems.refresh();
      } else {
        cartItems.add({
          'name': selectedProduct.value!['name'],
          'price': selectedProduct.value!['price'],
          'quantity': quantity.value,
          'image': selectedProduct.value!['image'],
        });
      }
      _updateCartCount();
      Get.back(); // Go back from detail screen
      UIUtils.showSuccess('Item added to cart');
    }
  }

  void removeFromCart(int index) {
    cartItems.removeAt(index);
    _updateCartCount();
    UIUtils.showSuccess('Item removed from cart');
  }

  void updateCart() {
    // In a real app, this might sync with a server
    UIUtils.showSuccess('Cart updated successfully');
  }

  void simulateCartError() {
    UIUtils.showError('Unable to add item to cart');
  }

  void simulateProductUnavailable() {
    UIUtils.showError('Product is currently unavailable');
  }

  void proceedToCheckout() {
    Get.toNamed(AppRoutes.checkout);
  }

  void applyDiscount() {
    if (discountController.text.isNotEmpty) {
      UIUtils.showSuccess('Discount code applied successfully');
    }
  }
}
