import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';

/// Shown after a user's account/verification step succeeds.
/// Figma frame: "Account Verified Successfully" (348.51 x 790 preview,
/// designed against the standard 375x812 base used across the app).
class AccountVerifiedScreen extends StatelessWidget {
  const AccountVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              // Top back button
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(
                    Icons.arrow_back,
                    size: 22.sp,
                    color: AppColors.textDark,
                  ),
                ),
              ),

              // Center content: icon, title, subtitle
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _SuccessIcon(size: 96.w),
                      SizedBox(height: 24.h),
                      Text(
                        'Account Verified\nSuccessfully',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Your account has been verified\nsuccessfully.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Continue button
              Padding(
                padding: EdgeInsets.only(bottom: 24.h),
                child: PrimaryButton(
                  label: 'Continue',
                  onPressed: () {
                    // TODO: navigate to next screen (e.g. Home / Profile setup)
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Circular purple check icon used on success/confirmation screens.
/// Extracted as its own widget since this pattern (light circle bg +
/// bold icon) is likely to repeat on other success states in the app.
class _SuccessIcon extends StatelessWidget {
  final double size;

  const _SuccessIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryLight.withOpacity(0.25),
      ),
      child: Icon(
        Icons.check,
        color: AppColors.primary,
        size: size * 0.45,
      ),
    );
  }
}