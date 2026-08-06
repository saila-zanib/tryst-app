import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'notification_permission_screen.dart';

class SelectInterestsScreen extends StatefulWidget {
  const SelectInterestsScreen({super.key});

  @override
  State<SelectInterestsScreen> createState() => _SelectInterestsScreenState();
}

class _SelectInterestsScreenState extends State<SelectInterestsScreen> {
  final List<Map<String, dynamic>> _interests = [
    {'label': 'Technology', 'icon': 'assets/icons/interest_technology.svg', 'selected': false},
    {'label': 'Design', 'icon': 'assets/icons/interest_design.svg', 'selected': false},
    {'label': 'Business', 'icon': 'assets/icons/interest_briefcase.svg', 'selected': false},
    {'label': 'Marketing', 'icon': 'assets/icons/interest_marketing.svg', 'selected': false},
    {'label': 'Photography', 'icon': 'assets/icons/interest_camera.svg', 'selected': false},
    {'label': 'Travel', 'icon': 'assets/icons/interest_cross.svg', 'selected': false},
    {'label': 'Music', 'icon': 'assets/icons/interest_music.svg', 'selected': false},
    {'label': 'Sports', 'icon': 'assets/icons/interest_globe.svg', 'selected': false},
    {'label': 'Books', 'icon': 'assets/icons/interest_book.svg', 'selected': false},
    {'label': 'Health', 'icon': 'assets/icons/interest_heart.svg', 'selected': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),

              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, size: 22.sp),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),

              SizedBox(height: 16.h),

              Center(
                child: Column(
                  children: [
                    Text(
                      "Select Interests",
                      style: TextStyle(
                        fontSize: 20.67.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      "Choose topics you're interested in\nto personalize your experience.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF646489),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: 2.5,
                  ),
                  itemCount: _interests.length,
                  itemBuilder: (context, index) {
                    final interest = _interests[index];
                    final isSelected = interest['selected'] as bool;
                    final iconPath = interest['icon'] as String?;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _interests[index]['selected'] = !isSelected;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary.withAlpha(20)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey[300]!,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            iconPath != null
                                ? SvgPicture.asset(
                                    iconPath,
                                    width: 22.w,
                                    height: 22.w,
                                    colorFilter: ColorFilter.mode(
                                      isSelected
                                          ? AppColors.primary
                                          : AppColors.textGrey,
                                      BlendMode.srcIn,
                                    ),
                                  )
                                : Icon(
                                    Icons.design_services_outlined,
                                    size: 22.sp,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.textGrey,
                                  ),
                            SizedBox(width: 8.w),
                            Text(
                              interest['label'] as String,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 16.h),

              PrimaryButton(
                label: "Continue",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const NotificationPermissionScreen(),
                    ),
                  );
                },
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}