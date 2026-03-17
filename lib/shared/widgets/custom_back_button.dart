import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;

  const CustomBackButton({
    super.key,
    this.onPressed,
    this.backgroundColor = Colors.white,
    this.iconColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w),
      child: CircleAvatar(
        backgroundColor: backgroundColor,
        child: IconButton(
          icon: Icon(Icons.arrow_back, color: iconColor, size: 20.sp),
          onPressed: onPressed ?? () => Get.back(),
        ),
      ),
    );
  }
}
