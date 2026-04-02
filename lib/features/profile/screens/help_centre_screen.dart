import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/custom_back_button.dart';
import '../../../core/constants/app_colors.dart';

class HelpCentreScreen extends GetView<ProfileController> {
  const HelpCentreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        leading: const CustomBackButton(),
        title: Text(
          'Help Centre',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Container(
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
              children: [
                _buildFaqItem(
                  question: 'How do I book a service?',
                  answer: 'You can book a service through the Bookings tab. Browse available services, select your preferred date and time, and confirm your appointment',
                  isExpanded: true,
                ),
                _buildDivider(),
                _buildFaqItem(
                  question: 'How I order medcines',
                  answer: 'You can order medicines through the Store tab. Search for the medicine, add it to your cart, and proceed to checkout.',
                ),
                _buildDivider(),
                _buildFaqItem(
                  question: 'How I order medcines',
                  answer: 'You can order medicines through the Store tab. Search for the medicine, add it to your cart, and proceed to checkout.',
                ),
                _buildDivider(),
                _buildFaqItem(
                  question: 'How I order medcines',
                  answer: 'You can order medicines through the Store tab. Search for the medicine, add it to your cart, and proceed to checkout.',
                ),
                _buildDivider(),
                _buildFaqItem(
                  question: 'How I order medcines',
                  answer: 'You can order medicines through the Store tab. Search for the medicine, add it to your cart, and proceed to checkout.',
                ),
                _buildDivider(),
                _buildFaqItem(
                  question: 'How I order medcines',
                  answer: 'You can order medicines through the Store tab. Search for the medicine, add it to your cart, and proceed to checkout.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFaqItem({
    required String question,
    required String answer,
    bool isExpanded = false,
  }) {
    return Theme(
      data: ThemeData().copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: isExpanded,
        title: Text(
          question,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        trailing: Icon(
          Icons.keyboard_arrow_down,
          color: Colors.grey[600],
        ),
        childrenPadding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
        expandedAlignment: Alignment.topLeft,
        children: [
          Text(
            answer,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 0.5,
      color: Colors.grey[100],
      indent: 16.w,
      endIndent: 16.w,
    );
  }
}
