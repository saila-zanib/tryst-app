import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../core/utils/validation/interests_validation.dart';
import '../providers/user_provider.dart';
import '../widgets/app_snackbar.dart';
import '../widgets/primary_button.dart';
import 'notification_permission_screen.dart';

class SelectInterestsScreen extends StatefulWidget {
  const SelectInterestsScreen({super.key});

  @override
  State<SelectInterestsScreen> createState() => _SelectInterestsScreenState();
}

class _SelectInterestsScreenState extends State<SelectInterestsScreen> {
  static const Color _unselectedColor = Color(0xFF2B2A2F);

  final List<Map<String, dynamic>> _interests = [
    {
      'label': AppStrings.technology,
      'icon': 'assets/icons/interest_technology.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 16.9,
      'selectedBg': const Color(0xFFEDE6FF),
      'selectedBorder': const Color(0xFF9984FF),
    },
    {
      'label': AppStrings.design,
      'icon': 'assets/icons/interest_design.svg',
      'selected': false,
      'iconWidth': 33.0,
      'iconHeight': 33.0,
      'selectedBg': const Color(0xFFEDE6FF),
      'selectedBorder': const Color(0xFF9984FF),
    },
    {
      'label': AppStrings.business,
      'icon': 'assets/icons/interest_briefcase.svg',
      'selected': false,
      'iconWidth': 18.0,
      'iconHeight': 16.88,
    },
    {
      'label': AppStrings.marketing,
      'icon': 'assets/icons/interest_marketing.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 19.0,
    },
    {
      'label': AppStrings.photography,
      'icon': 'assets/icons/interest_camera.svg',
      'selected': false,
      'iconWidth': 18.0,
      'iconHeight': 15.75,
    },
    {
      'label': AppStrings.travel,
      'icon': 'assets/icons/interest_cross.svg',
      'selected': false,
      'iconWidth': 22.0,
      'iconHeight': 22.0,
    },
    {
      'label': AppStrings.music,
      'icon': 'assets/icons/interest_music.svg',
      'selected': false,
      'iconWidth': 15.0,
      'iconHeight': 17.5,
    },
    {
      'label': AppStrings.sports,
      'icon': 'assets/icons/interest_globe.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 19.0,
    },
    {
      'label': AppStrings.books,
      'icon': 'assets/icons/interest_book.svg',
      'selected': false,
      'iconWidth': 18.0,
      'iconHeight': 16.11,
    },
    {
      'label': AppStrings.health,
      'icon': 'assets/icons/interest_heart.svg',
      'selected': false,
      'iconWidth': 19.0,
      'iconHeight': 16.63,
    },
  ];

  Future<void> _saveInterests() async {
    final selected = _interests
        .where((interest) => interest['selected'] == true)
        .map((interest) => interest['label'] as String)
        .toList();

    // Validation from core
    final error = InterestsValidation.validateInterests(selected);
    if (error != null) {
      AppSnackBar.showError(context, error);
      return;
    }

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.saveInterests(selected);

    if (!mounted) return;

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const NotificationPermissionScreen(),
        ),
      );
    } else {
      AppSnackBar.showError(
        context,
        userProvider.errorMessage ?? AppStrings.interestsSaveFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = context.watch<UserProvider>().isSaving;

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
                      AppStrings.selectInterests,
                      style: TextStyle(
                        fontSize: 20.67.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      AppStrings.selectInterestsSubtitle,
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
                label: isSaving ? AppStrings.saving : AppStrings.continueText,
                onPressed: () {
                  if (isSaving) return;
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