import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final List<Color>? gradientColors;
  final String? backgroundImage;
  final Color? textColor;
  final double? width;
  final double? height;
  final Widget? icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.gradientColors,
    this.backgroundImage,
    this.textColor,
    this.width,
    this.height,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 55.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          // Always set a fallback color or gradient
          gradient: backgroundImage != null 
              ? null 
              : (gradientColors != null
                  ? LinearGradient(
                      colors: gradientColors!,
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    )
                  : (backgroundColor == null
                      ? const LinearGradient(
                          colors: [Color(0xFF86A8C4), Color(0xFFA1D1D2)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                      : null)),
          color: gradientColors == null && backgroundColor != null ? backgroundColor : null,
          // Image on top of the background color/gradient
          image: backgroundImage != null
              ? DecorationImage(
                  image: AssetImage(backgroundImage!),
                  fit: BoxFit.fill,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      icon!,
                      SizedBox(width: 10.w),
                    ],
                    Text(
                      text,
                      style: TextStyle(
                        color: textColor ?? Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
