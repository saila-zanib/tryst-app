import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'notification_permission_screen.dart';

class SelectInterestsScreen extends StatefulWidget {
  const SelectInterestsScreen({super.key});

  @override
  State<SelectInterestsScreen> createState() => _SelectInterestsScreenState();
}

class _SelectInterestsScreenState extends State<SelectInterestsScreen> {
  static const Color _unselectedColor = Color(0xFF2B2A2F);
  bool _isLoading = false;

  final List<Map<String, dynamic>> _interests = [
    {
      'label': 'Technology',
      'icon': 'assets/icons/interest_technology.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 16.9,
      'selectedBg': const Color(0xFFEDE6FF),
      'selectedBorder': const Color(0xFF9984FF),
    },
    {
      'label': 'Design',
      'icon': 'assets/icons/interest_design.svg',
      'selected': false,
      'iconWidth': 33.0,
      'iconHeight': 33.0,
      'selectedBg': const Color(0xFFEDE6FF),
      'selectedBorder': const Color(0xFF9984FF),
    },
    {
      'label': 'Business',
      'icon': 'assets/icons/interest_briefcase.svg',
      'selected': false,
      'iconWidth': 18.0,
      'iconHeight': 16.88,
    },
    {
      'label': 'Marketing',
      'icon': 'assets/icons/interest_marketing.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 19.0,
    },
    {
      'label': 'Photography',
      'icon': 'assets/icons/interest_camera.svg',
      'selected': false,
      'iconWidth': 18.0,
      'iconHeight': 15.75,
    },
    {
      'label': 'Travel',
      'icon': 'assets/icons/interest_cross.svg',
      'selected': false,
      'iconWidth': 22.0,
      'iconHeight': 22.0,
    },
    {
      'label': 'Music',
      'icon': 'assets/icons/interest_music.svg',
      'selected': false,
      'iconWidth': 15.0,
      'iconHeight': 17.5,
    },
    {
      'label': 'Sports',
      'icon': 'assets/icons/interest_globe.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 19.0,
    },
    {
      'label': 'Books',
      'icon': 'assets/icons/interest_book.svg',
      'selected': false,
      'iconWidth': 18.0,
      'iconHeight': 16.11,
    },
    {
      'label': 'Health',
      'icon': 'assets/icons/interest_heart.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 16.63,
    },
  ];

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _saveInterests() async {
    final selected = _interests
        .where((interest) => interest['selected'] == true)
        .map((interest) => interest['label'] as String)
        .toList();

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _showMessage("No logged in user found");
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'interests': selected,
      }, SetOptions(merge: true));

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const NotificationPermissionScreen(),
        ),
      );
    } catch (e) {
      if (mounted) _showMessage("Failed to save interests: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: 24.w,
            right: 24.w,
            top: MediaQuery.of(context).padding.top + 8.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                    childAspectRatio: 2.3,
                  ),
                  itemCount: _interests.length,
                  itemBuilder: (context, index) {
                    final interest = _interests[index];
                    final isSelected = interest['selected'] as bool;
                    final iconPath = interest['icon'] as String?;
                    final iconWidth = interest['iconWidth'] as double;
                    final iconHeight = interest['iconHeight'] as double;
                    final selectedBg = interest['selectedBg'] as Color?;
                    final selectedBorder =
                        interest['selectedBorder'] as Color?;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _interests[index]['selected'] = !isSelected;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (selectedBg ?? AppColors.primary.withAlpha(20))
                              : Colors.white,
                          borderRadius: BorderRadius.circular(9.r),
                          border: Border.all(
                            color: isSelected
                                ? (selectedBorder ?? AppColors.primary)
                                : Colors.grey[300]!,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            iconPath != null
                                ? SvgPicture.asset(
                                    iconPath,
                                    width: iconWidth.w,
                                    height: iconHeight.h,
                                    colorFilter: ColorFilter.mode(
                                      isSelected
                                          ? AppColors.primary
                                          : _unselectedColor,
                                      BlendMode.srcIn,
                                    ),
                                  )
                                : Icon(
                                    Icons.design_services_outlined,
                                    size: 22.sp,
                                    color: isSelected
                                        ? AppColors.primary
                                        : _unselectedColor,
                                  ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Text(
                                interest['label'] as String,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppColors.primary
                                      : _unselectedColor,
                                ),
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
                label: _isLoading ? "Saving..." : "Continue",
                onPressed: () {
                  if (_isLoading) return;
                  _saveInterests();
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