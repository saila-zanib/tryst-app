import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../providers/auth_provider.dart';
import 'verification_success_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  String get _otp => _otpController.text;

  // Old custom keypad logic (commented out as per software house's request)
  // void _onKeyTap(String value) {
  //   setState(() {
  //     if (value == "back") {
  //       if (_otp.isNotEmpty) {
  //         _otp = _otp.substring(0, _otp.length - 1);
  //       }
  //     } else if (_otp.length < 6) {
  //       _otp += value;
  //       if (_otp.length == 6) {
  //         Navigator.push(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) => const VerificationSuccessScreen(),
  //           ),
  //         );
  //       }
  //     }
  //   });
  // }

  void _onChanged(String value) {
    setState(() {});
    if (value.length == 6) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const VerificationSuccessScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show the signed-up user's email instead of a phone number
    final email = context.read<AppAuthProvider>().currentUser?.email ?? '';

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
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

                            SizedBox(height: 24.h),

                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    AppStrings.verifyYourAccount,
                                    style: TextStyle(
                                      fontSize: 20.67.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    AppStrings.codeSentTo,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 15.89.sp,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF737B98),
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    email,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 28.h),
                          ],
                        ),
                      ),

                      // OTP boxes (original design) + hidden TextField for native keyboard
                      GestureDetector(
                        onTap: () => _focusNode.requestFocus(),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 52.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(6, (index) {
                                  final isFilled = index < _otp.length;
                                  final isActive = index == _otp.length;
                                  return Container(
                                    width: 40.w,
                                    height: 57.h,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.circular(9.r),
                                      border: Border.all(
                                        color: isActive
                                            ? const Color(0xFF6E55CA)
                                            : const Color(0xFFD9D9ED),
                                        width: isActive ? 2.1 : 1.8,
                                      ),
                                    ),
                                    child: isFilled
                                        ? Text(
                                            _otp[index],
                                            style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.textDark,
                                            ),
                                          )
                                        : (isActive
                                            ? Container(
                                                width: 2.w,
                                                height: 24.h,
                                                color:
                                                    const Color(0xFF6E55CA),
                                              )
                                            : const SizedBox()),
                                  );
                                }),
                              ),
                            ),
                            // Invisible TextField that drives the native keyboard
                            Opacity(
                              opacity: 0,
                              child: SizedBox(
                                width: 1,
                                height: 1,
                                child: TextField(
                                  controller: _otpController,
                                  focusNode: _focusNode,
                                  autofocus: true,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(6),
                                  ],
                                  onChanged: _onChanged,
                                  showCursor: false,
                                  decoration: const InputDecoration(
                                    counterText: '',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 24.h),

                      Center(
                        child: Column(
                          children: [
                            Text(
                              AppStrings.didntReceiveCode,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: AppColors.textGrey,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                AppStrings.resendCode,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Expanded(child: SizedBox()),

                      // Old custom keypad UI (commented out as per software house's request)
                      // (kept in git history)

                      SizedBox(height: 32.h),
                    ],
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