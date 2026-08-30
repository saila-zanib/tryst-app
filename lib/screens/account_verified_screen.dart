import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'profile_screen.dart';

class VerificationSuccessScreen extends StatelessWidget {
  const VerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: 26.w,
            right: 26.w,
            top: MediaQuery.of(context).padding.top + 8.h,
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, size: 22.sp),
                  padding: EdgeInsets.zero,
                ),
              ),

              const Spacer(),

              // Circle with checkmark and sparkles
              SizedBox(
                width: 160.w,
                height: 160.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Sparkles
                    Positioned(
                      top: 10.h,
                      left: 25.w,
                      child: Image.asset('assets/images/sparkle.png',
                          width: 14.w),
                    ),
                    Positioned(
                      top: 25.h,
                      right: 15.w,
                      child: Image.asset('assets/images/sparkle.png',
                          width: 10.w),
                    ),
                    Positioned(
                      bottom: 15.h,
                      left: 15.w,
                      child: Image.asset('assets/images/sparkle.png',
                          width: 12.w),
                    ),
                    Positioned(
                      bottom: 25.h,
                      right: 20.w,
                      child: Image.asset('assets/images/sparkle.png',
                          width: 16.w),
                    ),
                    // Light purple circle
                    Container(
                      width: 124.w,
                      height: 124.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE6DBFF),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.check,
                          color: const Color(0xFF5F3CEF),
                          size: 45.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              // Heading
              Text(
                "Account Verified",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 20.67.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1B1A1F),
                ),
              ),
              Text(
                "Successfully",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 20.67.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1B1A1F),
                ),
              ),

              SizedBox(height: 8.h),

              // Subtitle
              SizedBox(
                width: 194.w,
                child: Text(
                  "Your account has been verified successfully.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.08.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.87,
                    color: const Color(0xFF737B98),
                  ),
                ),
              ),

              const Spacer(),

              // Continue button
              SizedBox(
                width: 327.w,
                child: PrimaryButton(
                  label: "Continue",
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}