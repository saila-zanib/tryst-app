import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import 'add_members_screen.dart';

class GroupDetailsScreen extends StatelessWidget {
  const GroupDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                        "Group Details",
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

                // Group photo with camera overlay
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 50.r,
                        backgroundImage: const AssetImage(
                          'assets/images/group_photo.png',
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 28.w,
                          height: 28.w,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            size: 13.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 12.h),

                Center(
                  child: Text(
                    "Weekend Travelers",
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
                    "Private Group · 12 Members",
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
                    _ActionButton(
                      icon: Icons.call_outlined,
                      label: "Audio Call",
                      onTap: () {},
                    ),
                    _ActionButton(
                      icon: Icons.videocam_outlined,
                      label: "Video Call",
                      onTap: () {},
                    ),
                    _ActionButton(
                      iconPath: 'assets/icons/add_members_icon.svg',
                      label: "Add Members",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AddMembersScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                SizedBox(height: 24.h),
                const Divider(height: 1),

                _MenuRow(
                  icon: Icons.info_outline,
                  iconColor: const Color(0xFF1C274C),
                  title: "Group Info",
                  subtitle: "Edit group name, description etc",
                  onTap: () {},
                ),
                const Divider(height: 1),
                _MenuRow(
                  iconPath: 'assets/icons/members_icon.svg',
                  iconColor: const Color(0xFF1C274C),
                  title: "Members",
                  subtitle: "12 Members",
                  onTap: () {},
                ),
                const Divider(height: 1),
                _MenuRow(
                  iconPath: 'assets/icons/manage_group_icon.svg',
                  iconColor: const Color(0xFF1C274C),
                  title: "Manage Group",
                  subtitle: "Admin settings and permissions",
                  onTap: () {},
                ),

                SizedBox(height: 24.h),
                const Divider(height: 1),

                _MenuRow(
                  icon: Icons.logout,
                  title: "Leave Group",
                  subtitle: null,
                  iconColor: Colors.red,
                  titleColor: Colors.red,
                  onTap: () {},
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

class _ActionButton extends StatelessWidget {
  final IconData? icon;
  final String? iconPath;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    this.icon,
    this.iconPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 98.w,
        height: 88.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(18.92.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0x40BABABA),
              offset: Offset(0, 0.9.h),
              blurRadius: 10.45,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconPath != null
                ? SvgPicture.asset(
                    iconPath!,
                    width: 20.w,
                    height: 20.w,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  )
                : Icon(icon, size: 20.sp, color: AppColors.primary),
            SizedBox(height: 6.h),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.49.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF656565),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData? icon;
  final String? iconPath;
  final Color? iconColor;
  final String title;
  final Color? titleColor;
  final String? subtitle;
  final VoidCallback onTap;

  const _MenuRow({
    this.icon,
    this.iconPath,
    this.iconColor,
    required this.title,
    this.titleColor,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: Row(
          children: [
            iconPath != null
                ? SvgPicture.asset(
                    iconPath!,
                    width: 22.w,
                    height: 22.w,
                    colorFilter: ColorFilter.mode(
                      iconColor ?? AppColors.textDark,
                      BlendMode.srcIn,
                    ),
                  )
                : Icon(
                    icon,
                    size: 22.sp,
                    color: iconColor ?? AppColors.textDark,
                  ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.97.sp,
                      fontWeight: FontWeight.w500,
                      color: titleColor ?? const Color(0xFF4E4E4E),
                    ),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: 2.h),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 12.1.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF9E9E9E),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (subtitle != null)
              Icon(
                Icons.chevron_right,
                size: 20.sp,
                color: AppColors.textGrey,
              ),
          ],
        ),
      ),
    );
  }
}