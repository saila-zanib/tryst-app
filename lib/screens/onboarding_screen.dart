import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'onboarding_screen_2.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/onboarding_1.png',
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 220.h,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withAlpha(153),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 280.h,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withAlpha(191),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Heading
            Positioned(
              top: 102.h,
              left: 24.w,
              right: 24.w,
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 31.29.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.31,
                    color: Colors.white,
                  ),
                  children: [
                    const TextSpan(text: "Find Your "),
                    TextSpan(
                      text: "People",
                      style: TextStyle(color: AppColors.primaryLight),
                    ),
                  ],
                ),
              ),
            ),

            // Subtitle
            Positioned(
              top: 149.h,
              left: 72.w,
              right: 72.w,
              child: Text(
                "Discover communities and meet people who get you.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16.97.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.17,
                  height: 1.4,
                  color: Colors.white70,
                ),
              ),
            ),

            Positioned(
              bottom: 40.h,
              left: 24.w,
              right: 24.w,
              child: Column(
                children: [
                  PrimaryButton(
                    label: "Continue",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnboardingScreen2(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 12.h),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.black.withAlpha(76),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        side: const BorderSide(color: Colors.white54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Skip",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}