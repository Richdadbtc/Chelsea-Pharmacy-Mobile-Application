import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isActive;
  final Color? backgroundColor;
  final List<Color>? gradientColors;
  final String? backgroundImage;
  final Color? textColor;
  final double? width;
  final double? height;
  final Widget? icon;
  final BorderSide? borderSide;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isActive = true,
    this.backgroundColor,
    this.gradientColors,
    this.backgroundImage,
    this.textColor,
    this.width,
    this.height,
    this.icon,
    this.borderSide,
  });

  @override
  Widget build(BuildContext context) {
    // Determine the effective background
    String? effectiveBackgroundImage = backgroundImage;
    List<Color>? effectiveGradientColors = gradientColors;
    
    // Default logic based on isActive
    if (backgroundImage == null && gradientColors == null && backgroundColor == null) {
      if (isActive) {
        effectiveBackgroundImage = 'assets/icons/main_button.png';
      } else {
        effectiveGradientColors = const [Color(0xFF86A8C4), Color(0xFFA1D1D2)];
      }
    }

    return GestureDetector(
      onTap: (isLoading || !isActive) ? null : onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 55.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          // Gradient or background image
          gradient: effectiveBackgroundImage != null 
              ? null 
              : (effectiveGradientColors != null
                  ? LinearGradient(
                      colors: effectiveGradientColors,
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
          color: effectiveGradientColors == null && backgroundColor != null ? backgroundColor : null,
          border: borderSide != null 
              ? Border.fromBorderSide(borderSide!)
              : ((backgroundColor == Colors.white || backgroundColor == Colors.transparent) 
                  ? Border.all(color: AppColors.primary, width: 1.w) 
                  : null),
          // Image on top of the background color/gradient
          image: effectiveBackgroundImage != null
              ? DecorationImage(
                  image: AssetImage(effectiveBackgroundImage),
                  fit: BoxFit.fill,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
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
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (icon != null) ...[
                          icon!,
                          SizedBox(width: 8.w),
                        ],
                        Text(
                          text,
                          style: TextStyle(
                            color: textColor ?? Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
