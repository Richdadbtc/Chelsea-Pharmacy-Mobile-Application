import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildNavItem(0, 'Home', AppAssets.homeIcon),
          _buildNavItem(1, 'Services', AppAssets.servicesIcon),
          _buildNavItem(2, 'Store', AppAssets.storeIcon),
          _buildNavItem(3, 'Appointment', AppAssets.appointmentIcon),
          _buildNavItem(4, 'Profile', AppAssets.profileIcon),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String label, String iconPath) {
    final bool isActive = currentIndex == index;
    final Color color = isActive ? AppColors.primary : AppColors.secondary;
    
    // Reduce size for Appointment and Profile icons for better visual balance
    final double iconSize = (index == 3 || index == 4) ? 20.w : 24.w;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: SvgPicture.asset(
                iconPath,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                width: iconSize,
                height: iconSize,
                fit: BoxFit.contain,
                placeholderBuilder: (BuildContext context) => Icon(
                  Icons.image_not_supported_outlined,
                  color: color,
                  size: iconSize,
                ),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 10.sp,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
