import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final String prefixIconPath;
  final bool obscureText;
  final Widget? suffixIcon;
  final Color fillColor;
  final bool showBorder;
  final bool isSvg;

  const AppTextField({
    super.key,
    this.controller,
    required this.hintText,
    required this.prefixIconPath,
    this.obscureText = false,
    this.suffixIcon,
    this.fillColor = const Color(0xFFF5F5F7),
    this.showBorder = false,
    this.isSvg = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: EdgeInsets.all(14.w),
          child: isSvg
              ? SvgPicture.asset(
                  prefixIconPath,
                  width: 20.w,
                  height: 20.w,
                  colorFilter: ColorFilter.mode(
                    AppColors.textGrey,
                    BlendMode.srcIn,
                  ),
                )
              : Image.asset(prefixIconPath, width: 20.w, height: 20.w),
        ),
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.textGrey),
        filled: true,
        fillColor: fillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: showBorder
              ? BorderSide(color: Colors.grey[300]!)
              : BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: showBorder
              ? BorderSide(color: Colors.grey[300]!)
              : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: showBorder
              ? BorderSide(color: AppColors.primary)
              : BorderSide.none,
        ),
        contentPadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      ),
    );
  }
}