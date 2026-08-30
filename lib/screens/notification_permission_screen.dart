import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/app_bottom_nav.dart';

class NotificationPermissionScreen extends StatelessWidget {
  const NotificationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                      left: 24.w,
                      right: 24.w,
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
                          width: 200.w,
                          height: 200.w,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/icons/notification_ellipse.svg',
                                width: 180.w,
                                height: 180.w,
                              ),
                              Positioned(
                                top: 20.h,
                                left: 20.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 14.w),
                              ),
                              Positioned(
                                top: 30.h,
                                right: 15.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 10.w),
                              ),
                              Positioned(
                                bottom: 30.h,
                                left: 15.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 12.w),
                              ),
                              Positioned(
                                bottom: 20.h,
                                right: 20.w,
                                child: Image.asset(
                                    'assets/images/sparkle.png',
                                    width: 16.w),
                              ),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/notification_bell.png',
                                    width: 100.w,
                                    height: 100.w,
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Image.asset(
                                      'assets/images/notification_chat.png',
                                      width: 35.w,
                                      height: 35.w,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 28.h),

                        Text(
                          "Stay Updated",
                          style: TextStyle(
                            fontSize: 20.67.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),

                        SizedBox(height: 8.h),

                        Text(
                          "Allow notifications to stay updated\nwith messages and community\nactivity.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF646489),
                          ),
                        ),

                        const Expanded(child: SizedBox()),

                        SizedBox(
                          width: 327.w,
                          child: PrimaryButton(
                            label: "Allow Notifications",
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainNavScreen(),
                                ),
                                (route) => false,
                              );
                            },
                          ),
                        ),

                        SizedBox(height: 16.h),

                        GestureDetector(
                          onTap: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MainNavScreen(),
                              ),
                              (route) => false,
                            );
                          },
                          child: Text(
                            "Not now",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),

                        SizedBox(height: 32.h),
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