import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/constants/app_colors.dart';

class AddressesScreen extends GetView<ProfileController> {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(
          'Addresses',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(
          () => controller.addresses.isEmpty
              ? _buildEmptyState(context)
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.all(24.w),
                        itemCount: controller.addresses.length,
                        itemBuilder: (context, index) {
                          final address = controller.addresses[index];
                          return _buildAddressCard(address, context);
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(24.w),
                      child: CustomButton(
                        text: 'Add New Address',
                        onPressed: () => _showAddressBottomSheet(context),
                        gradientColors: const [Color(0xFF2B578E), Color(0xFF2FA6A8)],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No addresses yet',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add your first delivery address',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 32.h),
          CustomButton(
            width: 200.w,
            text: 'Add New Address',
            onPressed: () => _showAddressBottomSheet(context),
            gradientColors: const [Color(0xFF2B578E), Color(0xFF2FA6A8)],
          ),
        ],
      ),
    );
  }

  void _showAddressBottomSheet(BuildContext context, {Address? address}) {
    final isEdit = address != null;
    final firstNameController = TextEditingController(text: address?.firstName ?? '');
    final lastNameController = TextEditingController(text: address?.lastName ?? '');
    final addressLineController = TextEditingController(text: address?.addressLine ?? '');
    final cityController = TextEditingController(text: address?.city ?? '');
    final postcodeController = TextEditingController(text: address?.postcode ?? '');
    final phoneController = TextEditingController(text: address?.phoneNumber ?? '');

    final isTyping = (address != null).obs;

    void updateTyping() {
      isTyping.value = firstNameController.text.isNotEmpty ||
          lastNameController.text.isNotEmpty ||
          addressLineController.text.isNotEmpty ||
          cityController.text.isNotEmpty ||
          postcodeController.text.isNotEmpty ||
          phoneController.text.isNotEmpty;
    }

    firstNameController.addListener(updateTyping);
    lastNameController.addListener(updateTyping);
    addressLineController.addListener(updateTyping);
    cityController.addListener(updateTyping);
    postcodeController.addListener(updateTyping);
    phoneController.addListener(updateTyping);

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isEdit ? 'Edit Delivery Address' : 'Add Delivery Address',
                    style: TextStyle(
                      fontSize: 20.sp,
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
              SizedBox(height: 32.h),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: firstNameController,
                      label: 'First name',
                      hint: 'Enter first name',
                      labelStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E232C),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomTextField(
                      controller: lastNameController,
                      label: 'Last name',
                      hint: 'Enter last name',
                      labelStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E232C),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              CustomTextField( 
                controller: addressLineController,
                label: 'Address Line',
                hint: 'Enter your address',
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: cityController,
                      label: 'City',
                      hint: 'Enter your city',
                      labelStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E232C),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomTextField(
                      controller: postcodeController,
                      label: 'Postcode',
                      hint: 'Enter postcode',
                      labelStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E232C),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: phoneController,
                label: 'Phone number',
                hint: 'Enter phone number',
                keyboardType: TextInputType.phone,
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 32.h),
              Obx(() => CustomButton(
                text: isEdit ? 'Update Address' : 'Save Address',
                onPressed: () {
                  final newAddress = Address(
                    id: address?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                    firstName: firstNameController.text,
                    lastName: lastNameController.text,
                    addressLine: addressLineController.text,
                    city: cityController.text,
                    postcode: postcodeController.text,
                    phoneNumber: phoneController.text,
                    title: '${firstNameController.text} design',
                  );

                  if (isEdit) {
                    controller.updateAddress(newAddress);
                  } else {
                    controller.addAddress(newAddress);
                  }
                  Get.back();
                },
                isActive: isTyping.value,
                backgroundImage: 'assets/icons/main_button.png',
              )),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildAddressCard(Address address, BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 24.h),
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF2FA6A8), width: 1.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.location_on_outlined,
                  color: const Color(0xFF2FA6A8),
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      address.title,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E232C),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      address.addressLine,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[500],
                        height: 1.4,
                      ),
                    ),
                    Text(
                      '${address.city}, ${address.postcode}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[500],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.delete_outline,
                  label: 'Delete',
                  onTap: () => _showDeleteConfirmationModal(address.id),
                  isDelete: true,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.edit_outlined,
                  label: 'Edit',
                  onTap: () => _showAddressBottomSheet(context, address: address),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDelete = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F4F7),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: isDelete ? const Color(0xFFF24E4E) : const Color(0xFF1E232C),
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: isDelete ? const Color(0xFFF24E4E) : const Color(0xFF1E232C),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmationModal(String addressId) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Delete Address',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Are you sure you want to delete this address?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Delete',
                onPressed: () {
                  controller.removeAddress(addressId);
                  Get.back();
                },
                backgroundColor: const Color(0xFFF24E4E),
                textColor: Colors.white,
              ),
              SizedBox(height: 16.h),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E232C),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
            ],
          ),
        ),
      ),
    );
  }
}
