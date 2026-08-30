import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';

class PasswordSuccessScreen extends StatelessWidget {
  const PasswordSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6F9),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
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

                        const Expanded(child: SizedBox()),

                        SizedBox(
                          width: 260.w,
                          height: 260.w,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                'assets/images/ellipse_18.png',
                                width: 250.w,
                                height: 250.w,
                              ),
                              Positioned(
                                top: 40.h,
                                left: 55.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 14.w),
                              ),
                              Positioned(
                                top: 55.h,
                                right: 45.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 10.w),
                              ),
                              Positioned(
                                bottom: 45.h,
                                left: 45.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 12.w),
                              ),
                              Positioned(
                                bottom: 55.h,
                                right: 50.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 16.w),
                              ),
                              Image.asset(
                                'assets/images/success_icon.png',
                                width: 90.w,
                                height: 90.w,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 24.h),

                        Text(
                          "Password Reset\nSuccessfully",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20.67.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),

                        SizedBox(height: 8.h),

                        Text(
                          "Your password has been\nupdated successfully.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF646489),
                          ),
                        ),

                        const Expanded(child: SizedBox()),

                        SizedBox(
                          width: 327.w,
                          child: PrimaryButton(
                            label: "Back to Login",
                            onPressed: () {
                              Navigator.popUntil(
                                  context, (route) => route.isFirst);
                            },
                          ),
                        ),

                        SizedBox(height: 16.h),

                        GestureDetector(
                          onTap: () {
                            // TODO: Navigate to help/support
                          },
                          child: Text(
                            "Need help?",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),

                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}