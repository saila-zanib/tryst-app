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
    this.fillColor = const Color(0xFFFFFFFF),
    this.showBorder = true,
    this.isSvg = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 327.w,
      height: 54.h,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
        decoration: InputDecoration(
          prefixIcon: Padding(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 12.w,
              top: 18.h,
              bottom: 18.h,
            ),
            child: isSvg
                ? SvgPicture.asset(
                    prefixIconPath,
                    width: 16.67.w,
                    height: 16.67.h,
                  )
                : Image.asset(
                    prefixIconPath,
                    width: 16.67.w,
                    height: 16.67.h,
                  ),
          ),
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 14.sp,
            color: AppColors.textGrey,
          ),
          filled: true,
          fillColor: fillColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: showBorder
                ? const BorderSide(color: Color(0xFFE8E9EC), width: 1)
                : BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: showBorder
                ? const BorderSide(color: Color(0xFFE8E9EC), width: 1)
                : BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: AppColors.primary, width: 1),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 14.h,
          ),
        ),
      ),
    );
  }
}