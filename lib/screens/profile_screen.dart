import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../core/utils/validation/profile_validation.dart';
import '../providers/user_provider.dart';
import '../widgets/app_snackbar.dart';
import '../widgets/primary_button.dart';
import 'select_interests_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _bioController = TextEditingController();
  int _bioLength = 0;

  @override
  void initState() {
    super.initState();
    _bioController.addListener(_updateBioLength);
  }

  void _updateBioLength() {
    setState(() {
      _bioLength = _bioController.text.length;
    });
  }

  @override
  void dispose() {
    _bioController.removeListener(_updateBioLength);
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    final name = _nameController.text.trim();
    final username = _usernameController.text.trim();
    final bio = _bioController.text.trim();

    // Validation from core
    final error = ProfileValidation.validateProfile(
      name: name,
      username: username,
    );
    if (error != null) {
      AppSnackBar.showError(context, error);
      return;
    }

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.saveProfile(
      name: name,
      username: username,
      bio: bio,
    );

    if (!mounted) return;

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SelectInterestsScreen(),
        ),
      );
    } else {
      AppSnackBar.showError(
        context,
        userProvider.errorMessage ?? AppStrings.profileSaveFailed,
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
          child: SingleChildScrollView(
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
                        AppStrings.completeYourProfile,
                        style: TextStyle(
                          fontSize: 20.67.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        AppStrings.completeProfileSubtitle,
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

                Center(
                  child: SvgPicture.asset(
                    'assets/icons/profile_avatar.svg',
                    width: 90.w,
                    height: 90.w,
                  ),
                ),

                SizedBox(height: 24.h),

                Text(
                  AppStrings.fullName,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.94.sp,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6.h),
                TextField(
                  controller: _nameController,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                  decoration: InputDecoration(
                    hintText: AppStrings.enterFullName,
                    hintStyle: TextStyle(
                        fontSize: 14.sp, color: AppColors.textGrey),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 14.h),
                  ),
                ),

                SizedBox(height: 16.h),

                Text(
                  AppStrings.username,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.94.sp,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6.h),
                TextField(
                  controller: _usernameController,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                  decoration: InputDecoration(
                    hintText: AppStrings.enterUsername,
                    hintStyle: TextStyle(
                        fontSize: 14.sp, color: AppColors.textGrey),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 14.h),
                  ),
                ),

                SizedBox(height: 16.h),

                Text(
                  AppStrings.bioOptional,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.94.sp,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6.h),
                Stack(
                  children: [
                    TextField(
                      controller: _bioController,
                      maxLines: 4,
                      maxLength: 120,
                      style: TextStyle(
                          fontSize: 14.sp, color: AppColors.textDark),
                      decoration: InputDecoration(
                        hintText: AppStrings.bioHint,
                        hintStyle: TextStyle(
                            fontSize: 14.sp, color: AppColors.textGrey),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 14.h),
                        counterText: "",
                      ),
                    ),
                    Positioned(
                      bottom: 8.h,
                      right: 12.w,
                      child: Text(
                        "$_bioLength/120",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24.h),

                PrimaryButton(
                  label: isSaving ? AppStrings.saving : AppStrings.continueText,
                  onPressed: () {
                    if (isSaving) return;
                    _saveProfile();
                  },
                ),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}