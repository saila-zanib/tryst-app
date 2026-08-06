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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 26.w),
          child: Column(
            children: [
              SizedBox(height: 8.h),

              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, size: 22.sp),
                  padding: EdgeInsets.zero,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: 160.w,
                height: 160.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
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
                    Container(
                      width: 100.w,
                      height: 100.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withAlpha(76),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Container(
                          width: 80.w,
                          height: 80.w,
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 36.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              Text(
                "Account Verified\nSuccessfully",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20.67.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),

              SizedBox(height: 8.h),

              Text(
                "Your account has been\nverified successfully.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF646489),
                ),
              ),

              const Spacer(),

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