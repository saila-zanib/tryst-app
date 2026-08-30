import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/app_text_field.dart';
import 'password_success_screen.dart';
import 'login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(Icons.arrow_back, size: 22.sp),
                          padding: EdgeInsets.zero,
                          alignment: Alignment.centerLeft,
                        ),

                        SizedBox(height: 20.h),

                        SizedBox(
                          width: 327.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Reset Password",
                                style: TextStyle(
                                  fontSize: 20.67.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "Enter your new password below to reset your password.",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF646489),
                                ),
                              ),
                              SizedBox(height: 32.h),
                              AppTextField(
                                controller: _passwordController,
                                hintText: "Enter new password",
                                prefixIconPath: 'assets/icons/lock_icon.svg',
                                isSvg: true,
                                obscureText: true,
                                fillColor: Colors.white,
                                showBorder: true,
                              ),
                              SizedBox(height: 16.h),
                              AppTextField(
                                controller: _confirmPasswordController,
                                hintText: "Confirm new password",
                                prefixIconPath: 'assets/icons/lock_icon.svg',
                                isSvg: true,
                                obscureText: true,
                                fillColor: Colors.white,
                                showBorder: true,
                              ),
                            ],
                          ),
                        ),

                        const Expanded(child: SizedBox()),

                        SizedBox(
                          width: 327.w,
                          child: PrimaryButton(
                            label: "Reset password",
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const PasswordSuccessScreen(),
                                ),
                              );
                            },
                          ),
                        ),

                        SizedBox(height: 20.h),

                        Center(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                ),
                                (route) => false,
                              );
                            },
                            child: Text(
                              "Back to login",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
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