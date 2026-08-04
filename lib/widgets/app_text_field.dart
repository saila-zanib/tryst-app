import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final String prefixIconPath;
  final bool obscureText;
  final Widget? suffixIcon;

  const AppTextField({
    super.key,
    this.controller,
    required this.hintText,
    required this.prefixIconPath,
    this.obscureText = false,
    this.suffixIcon,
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
          child: Image.asset(prefixIconPath, width: 20.w, height: 20.w),
        ),
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.textGrey),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      ),
    );
  }
}