import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';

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

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
        ),
        padding: EdgeInsets.all(24.w),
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
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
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
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomTextField(
                      controller: lastNameController,
                      label: 'Last name',
                      hint: 'Enter last name',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              CustomTextField( 
                controller: addressLineController,
                label: 'Address Line',
                hint: 'Enter your address',
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: cityController,
                      label: 'City',
                      hint: 'Enter your city',
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomTextField(
                      controller: postcodeController,
                      label: 'Postcode',
                      hint: 'Enter postcode',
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
                backgroundImage: isTyping.value ? AppAssets.mainButton : null,
                gradientColors: isTyping.value ? null : const [
                  Color(0xFF86A8C4),
                  Color(0xFFA1D1D2),
                ],
              )),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddressCard(Address address, BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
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
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.location_on_outlined,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                address.title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.only(left: 40.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address.addressLine,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${address.city}, ${address.postcode}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.edit_outlined,
                  label: 'Edit',
                  onTap: () => _showAddressBottomSheet(context, address: address),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.delete_outline,
                  label: 'Delete',
                  onTap: () => controller.removeAddress(address.id),
                  isDelete: true,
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
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isDelete ? Colors.red.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18.sp,
              color: isDelete ? Colors.red : Colors.black,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: isDelete ? Colors.red : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
