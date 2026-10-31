import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';

// Square button used on details screens (Audio Call, Video Call, etc.)
class DetailsActionButton extends StatelessWidget {
  final IconData? icon;
  final String? iconPath;
  final String label;
  final VoidCallback onTap;

  const DetailsActionButton({
    super.key,
    this.icon,
    this.iconPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 98.w,
        height: 88.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(18.92.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0x40BABABA),
              offset: Offset(0, 0.9.h),
              blurRadius: 10.45,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconPath != null
                ? SvgPicture.asset(
                    iconPath!,
                    width: 20.w,
                    height: 20.w,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  )
                : Icon(icon, size: 20.sp, color: AppColors.primary),
            SizedBox(height: 6.h),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.49.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF656565),
              ),
            ),
          ],
        ),
      ),
    );
  }
}