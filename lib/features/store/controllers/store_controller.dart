import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../auth/controllers/auth_controller.dart';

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
      'name': 'Panadol Advance 500mg',
      'category': 'Pain Relief',
      'price': 4.99,
      'image': AppAssets.fluVaccination1,
      'description': 'Effective pain relief for headaches and more.',
    },
    {
      'id': '2',
      'name': 'Vitamin C 1000mg',
      'category': 'Vitamins',
      'price': 8.50,
      'image': AppAssets.fluVaccination2,
      'description': 'Support your immune system with Vitamin C.',
    },
    {
      'id': '3',
      'name': 'Clarityn Allergy Relief',
      'category': 'Allergy',
      'price': 6.99,
      'image': AppAssets.fluVaccination1,
      'description': 'Fast relief from hayfever and allergy symptoms.',
    },
  ];

  final List<String> categories = [
    'All',
    'Pain Relief',
    'Vitamins',
    'Allergy',
    'Wellness',
  ];

  // Request Product State
  final requestProductNameController = TextEditingController();
  final requestDescriptionController = TextEditingController();

  // Product Detail State
  final selectedProduct = Rxn<Map<String, dynamic>>();
  final quantity = 1.obs;
  final selectedIntakeType = ''.obs;

  // Cart State
  final cartItems = <Map<String, dynamic>>[].obs;
  
  // Checkout State
  final selectedDeliveryMethod = 'Pickup'.obs; // 'Pickup' or 'Shipping'
  final selectedPickupPayment = 'Pay Now'.obs; // 'Pay Now' or 'Pay at Pharmacy'
  final discountController = TextEditingController();
  final isOrderItemsExpanded = false.obs;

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

    // Initialize with more items for the UI demo as seen in the image
    cartItems.addAll([
      {
        'name': 'Paracetamol 500mg Tablets',
        'price': 3.99,
        'quantity': 2,
        'image': AppAssets.fluVaccination1,
      },
      {
        'name': 'Paracetamol 500mg Tablets',
        'price': 3.99,
        'quantity': 2,
        'image': AppAssets.fluVaccination1,
      },
      {
        'name': 'Paracetamol 500mg Tablets',
        'price': 3.99,
        'quantity': 2,
        'image': AppAssets.fluVaccination1,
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
      Get.snackbar(
        'Error',
        'Please enter a product name',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.back(); // Close Request screen
      
      // Show success modal or snackbar
      Get.snackbar(
        'Success',
        'Your product request has been submitted successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
      
      // Clear controllers
      requestProductNameController.clear();
      requestDescriptionController.clear();
    });
  }

  double get subtotal => cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));
  double get vat => subtotal * 0.20;
  double get total => subtotal + vat;

  void completeOrder() {
    // Capture order summary for the confirmation screen
    lastOrderItems.assignAll(cartItems);
    lastOrderSubtotal.value = subtotal;
    lastOrderVat.value = vat;
    lastOrderTotal.value = total;

    // In a real app, you'd send the order to a server here
    Get.toNamed(AppRoutes.orderConfirmation);
    // Clear cart after order is placed
    cartItems.clear();
    _updateCartCount();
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
                backgroundImage: AppAssets.mainButton,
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
  }

  void decrementCartItemQuantity(int index) {
    if (cartItems[index]['quantity'] > 1) {
      cartItems[index]['quantity']--;
      cartItems.refresh();
      _updateCartCount();
    }
  }

  void removeCartItem(int index) {
    Get.dialog(
      Dialog(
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
    Get.toNamed(AppRoutes.productDetail);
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
      Get.snackbar(
        'Login Required',
        'Please login to add products to your cart',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    if (selectedProduct.value != null) {
      cartItems.add({
        'name': selectedProduct.value!['name'],
        'price': selectedProduct.value!['price'],
        'quantity': quantity.value,
        'image': selectedProduct.value!['image'],
      });
      _updateCartCount();
    }
    Get.back();
    Get.snackbar(
      'Success',
      'Product added to cart',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primary,
      colorText: Colors.white,
    );
  }

  void proceedToCheckout() {
    Get.toNamed(AppRoutes.checkout);
  }

  void applyDiscount() {
    if (discountController.text.isNotEmpty) {
      Get.snackbar(
        'Success',
        'Discount code applied successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
    }
  }
}
