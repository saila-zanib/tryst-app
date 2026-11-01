import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../core/utils/name_utils.dart';
import '../providers/call_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/app_snackbar.dart';
import '../widgets/details_action_button.dart';
import '../widgets/details_menu_row.dart';

// Shows the other person's info in a 1-to-1 chat
class UserDetailsScreen extends StatelessWidget {
  final String userId;
  final String name; // fallback if user data isn't loaded yet

  const UserDetailsScreen({
    super.key,
    required this.userId,
    required this.name,
  });

  Future<void> _startCall(BuildContext context, {required bool isVideo}) async {
    // Save the call in the call log
    await context.read<CallProvider>().logCall(
          otherUserId: userId,
          isVideo: isVideo,
        );
    if (!context.mounted) return;
    AppSnackBar.showInfo(context, AppStrings.callingNotAvailable);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().getUserById(userId);

    final displayName =
        (user != null && user.name.isNotEmpty) ? user.name : name;
    final username = (user != null && user.username.isNotEmpty)
        ? "@${user.username}"
        : AppStrings.noUsername;
    final email = user?.email ?? '';
    final bio = (user != null && user.bio.isNotEmpty)
        ? user.bio
        : AppStrings.noBioYet;
    final interests = (user != null && user.interests.isNotEmpty)
        ? user.interests.join(", ")
        : AppStrings.noInterestsYet;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
              top: MediaQuery.of(context).padding.top + 12.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, size: 18.sp),
                      padding: EdgeInsets.zero,
                    ),
                    Expanded(
                      child: Text(
                        AppStrings.contactInfo,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    SizedBox(width: 40.w),
                  ],
                ),

                SizedBox(height: 20.h),

                // Avatar with initials
                Center(
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundColor: AppColors.primaryLight,
                    child: Text(
                      NameUtils.initials(displayName),
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 12.h),

                Center(
                  child: Text(
                    displayName,
                    style: TextStyle(
                      fontSize: 18.53.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Center(
                  child: Text(
                    username,
                    style: TextStyle(
                      fontSize: 12.92.sp,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.26,
                      color: AppColors.textGrey,
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                // Action buttons row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DetailsActionButton(
                      icon: Icons.chat_bubble_outline,
                      label: AppStrings.message,
                      onTap: () => Navigator.pop(context), // back to chat
                    ),
                    DetailsActionButton(
                      icon: Icons.call_outlined,
                      label: AppStrings.audioCall,
                      onTap: () => _startCall(context, isVideo: false),
                    ),
                    DetailsActionButton(
                      icon: Icons.videocam_outlined,
                      label: AppStrings.videoCall,
                      onTap: () => _startCall(context, isVideo: true),
                    ),
                  ],
                ),

                SizedBox(height: 24.h),
                const Divider(height: 1),

                DetailsMenuRow(
                  icon: Icons.email_outlined,
                  iconColor: const Color(0xFF1C274C),
                  title: AppStrings.email,
                  subtitle: email,
                ),
                const Divider(height: 1),
                DetailsMenuRow(
                  icon: Icons.info_outline,
                  iconColor: const Color(0xFF1C274C),
                  title: AppStrings.bio,
                  subtitle: bio,
                ),
                const Divider(height: 1),
                DetailsMenuRow(
                  icon: Icons.favorite_border,
                  iconColor: const Color(0xFF1C274C),
                  title: AppStrings.interests,
                  subtitle: interests,
                ),
                const Divider(height: 1),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}