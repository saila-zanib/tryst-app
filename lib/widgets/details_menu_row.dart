import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';

// Row with icon, title and subtitle, used on details screens
class DetailsMenuRow extends StatelessWidget {
  final IconData? icon;
  final String? iconPath;
  final Color? iconColor;
  final String title;
  final Color? titleColor;
  final String? subtitle;
  final bool showArrow;
  final VoidCallback? onTap;

  const DetailsMenuRow({
    super.key,
    this.icon,
    this.iconPath,
    this.iconColor,
    required this.title,
    this.titleColor,
    this.subtitle,
    this.showArrow = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: Row(
          children: [
            iconPath != null
                ? SvgPicture.asset(
                    iconPath!,
                    width: 22.w,
                    height: 22.w,
                    colorFilter: ColorFilter.mode(
                      iconColor ?? AppColors.textDark,
                      BlendMode.srcIn,
                    ),
                  )
                : Icon(
                    icon,
                    size: 22.sp,
                    color: iconColor ?? AppColors.textDark,
                  ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.97.sp,
                      fontWeight: FontWeight.w500,
                      color: titleColor ?? const Color(0xFF4E4E4E),
                    ),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: 2.h),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 12.1.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF9E9E9E),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (showArrow)
              Icon(
                Icons.chevron_right,
                size: 20.sp,
                color: AppColors.textGrey,
              ),
          ],
        ),
      ),
    );
  }
}