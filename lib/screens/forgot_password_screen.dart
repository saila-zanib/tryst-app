import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/app_text_field.dart';
import 'reset_password_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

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

                        // Heading
                        Center(
                          child: Text(
                            "Forgot Password",
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 20.67.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1B1A1F),
                            ),
                          ),
                        ),

                        SizedBox(height: 8.h),

                        // Subtitle
                        Center(
                          child: Text(
                            "Enter your email to reset your password",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 15.2.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF737B98),
                            ),
                          ),
                        ),

                        SizedBox(height: 32.h),

                        // Email field
                        AppTextField(
                          controller: _emailController,
                          hintText: "Email Address",
                          prefixIconPath: 'assets/icons/email_icon.svg',
                          isSvg: true,
                        ),

                        const Expanded(child: SizedBox()),

                        // Send OTP button
                        SizedBox(
                          width: 327.w,
                          height: 50.h,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6A50E9),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(41.r),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ResetPasswordScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Send OTP",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 15.44.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 20.h),

                        // Back to login
                        Center(
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Text(
                              "Back to login",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 15.44.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF6A50E9),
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