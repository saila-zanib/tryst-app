import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSnackBar {
  AppSnackBar._(); // no object needed, only static methods

  static const Color _errorColor = Color(0xFFE5484D);
  static const Color _successColor = Color(0xFF30A46C);
  static const Color _infoColor = Color(0xFF6A50E9);

  // Red, for errors (validation, login failed, etc.)
  static void showError(BuildContext context, String message) {
    _show(context, message, _errorColor, Icons.error_outline);
  }

  // Green, for success (profile saved, email sent, etc.)
  static void showSuccess(BuildContext context, String message) {
    _show(context, message, _successColor, Icons.check_circle_outline);
  }

  // Purple, for general info
  static void showInfo(BuildContext context, String message) {
    _show(context, message, _infoColor, Icons.info_outline);
  }

  static void _show(
    BuildContext context,
    String message,
    Color color,
    IconData icon,
  ) {
    final messenger = ScaffoldMessenger.of(context);

    // Remove old snackbar first, so they don't pile up
    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        elevation: 6,
        duration: const Duration(seconds: 3),
        margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 20.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22.sp),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}