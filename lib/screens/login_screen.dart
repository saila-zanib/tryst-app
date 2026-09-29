import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/app_text_field.dart';
import '../widgets/social_button.dart';
import 'forgot_password_screen.dart';
import 'create_account_screen.dart';
import '../widgets/app_bottom_nav.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showMessage("Please enter your email and password");
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
                MaterialPageRoute(builder: (context) => const MainNavScreen()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'invalid-email':
          message = "That email address is not valid";
          break;
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          message = "Wrong email or password";
          break;
        case 'too-many-requests':
          message = "Too many attempts. Please try again later";
          break;
        case 'network-request-failed':
          message = "No internet connection";
          break;
        default:
          message = "Login failed (${e.code}): ${e.message}";
      }
      if (mounted) _showMessage(message);
    } catch (e) {
      if (mounted) _showMessage("Something went wrong: $e");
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
          padding: EdgeInsets.symmetric(horizontal: 26.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top + 8.h),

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
                        "Welcome back",
                        style: TextStyle(
                          fontSize: 20.67.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "Login to continue",
                        style: TextStyle(
                          fontSize: 16.04.sp,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                          color: const Color(0xFF646489),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 28.h),

                AppTextField(
                  controller: _emailController,
                  hintText: "Email",
                  prefixIconPath: 'assets/icons/email_icon.svg',
                  isSvg: true,
                ),

                SizedBox(height: 16.h),

                AppTextField(
                  controller: _passwordController,
                  hintText: "Password",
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

                SizedBox(height: 10.h),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgotPasswordScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      "Forget Password?",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16.h),

                PrimaryButton(
                  label: _isLoading ? "Logging in..." : "Log in",
                  onPressed: () {
                    if (_isLoading) return;
                    _login();
                  },
                ),

                SizedBox(height: 20.h),

                Center(
                  child: Text(
                    "Or continue with",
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
                        label: "Apple",
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: SocialButton(
                        iconPath: 'assets/icons/google_icon.svg',
                        label: "Google",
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
                      "Already have an account? ",
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 13.sp,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CreateAccountScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign in",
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