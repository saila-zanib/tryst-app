import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../core/utils/validation/signup_validation.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_snackbar.dart';
import '../widgets/primary_button.dart';
import '../widgets/app_text_field.dart';
import '../widgets/social_button.dart';
// OTP screen disabled for now: Firebase does not send a 6-digit email OTP.
// import 'otp_verification_screen.dart';
import 'profile_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmPasswordController.text;

    // Validation from core
    final error = SignupValidation.validateSignup(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirm,
      agreedToTerms: _agreedToTerms,
    );
    if (error != null) {
      AppSnackBar.showError(context, error);
      return;
    }

    final authProvider = context.read<AppAuthProvider>();
    final success = await authProvider.signUp(name, email, password);

    if (!mounted) return;

    if (success) {
      // OTP step disabled for now (Firebase does not send email OTP).
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => const OtpVerificationScreen(),
      //   ),
      // );

      // Go straight to Complete Your Profile
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProfileScreen(),
        ),
      );
    } else {
      AppSnackBar.showError(
        context,
        authProvider.errorMessage ?? AppStrings.signUpFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AppAuthProvider>().isLoading;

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

                SizedBox(height: 4.h),

                Center(
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/logo_icon.svg',
                        width: 56.w,
                        height: 38.h,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        AppStrings.createAccount,
                        style: TextStyle(
                          fontSize: 20.67.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        AppStrings.createAccountSubtitle,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF646489),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                AppTextField(
                  controller: _nameController,
                  hintText: AppStrings.fullName,
                  prefixIconPath: 'assets/icons/person_icon.svg',
                  isSvg: true,
                ),

                SizedBox(height: 14.h),

                AppTextField(
                  controller: _emailController,
                  hintText: AppStrings.emailAddress,
                  prefixIconPath: 'assets/icons/email_icon.svg',
                  isSvg: true,
                ),

                SizedBox(height: 14.h),

                AppTextField(
                  controller: _passwordController,
                  hintText: AppStrings.password,
                  prefixIconPath: 'assets/icons/lock_icon.svg',
                  isSvg: true,
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      size: 18.sp,
                      color: AppColors.textGrey,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),

                SizedBox(height: 14.h),

                AppTextField(
                  controller: _confirmPasswordController,
                  hintText: AppStrings.confirmPassword,
                  prefixIconPath: 'assets/icons/lock_icon.svg',
                  isSvg: true,
                  obscureText: _obscureConfirmPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      size: 18.sp,
                      color: AppColors.textGrey,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),
                ),

                SizedBox(height: 14.h),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 2.h),
                      child: SizedBox(
                        width: 19.w,
                        height: 19.w,
                        child: Checkbox(
                          value: _agreedToTerms,
                          activeColor: AppColors.primary,
                          checkColor: Colors.white,
                          side: const BorderSide(
                            color: Color(0xFFE2E1E9),
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          onChanged: (value) {
                            setState(() {
                              _agreedToTerms = value ?? false;
                            });
                          },
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 190.w,
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.94.sp,
                            fontWeight: FontWeight.w500,
                            height: 1.93,
                            color: Colors.black,
                          ),
                          children: [
                            const TextSpan(text: AppStrings.iAgreeTo),
                            TextSpan(
                              text: AppStrings.termsOfService,
                              style: TextStyle(color: AppColors.primary),
                            ),
                            const TextSpan(text: AppStrings.and),
                            TextSpan(
                              text: AppStrings.privacyPolicy,
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 18.h),

                PrimaryButton(
                  label: isLoading
                      ? AppStrings.creatingAccount
                      : AppStrings.createAccount,
                  onPressed: () {
                    if (isLoading) return;
                    _signUp();
                  },
                ),

                SizedBox(height: 18.h),

                Center(
                  child: Text(
                    AppStrings.orContinueWith,
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 13.sp,
                    ),
                  ),
                ),

                SizedBox(height: 14.h),

                Row(
                  children: [
                    Expanded(
                      child: SocialButton(
                        iconPath: 'assets/icons/apple_icon.svg',
                        label: AppStrings.apple,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: SocialButton(
                        iconPath: 'assets/icons/google_icon.svg',
                        label: AppStrings.google,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 18.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.alreadyHaveAccount,
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 13.sp,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        AppStrings.logIn,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ],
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