import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import 'calls_screen.dart';
import 'chats_screen.dart';
import 'discover_screen.dart';
import 'notifications_screen.dart';
import 'profile_tab_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _selectedTab = 3;

  static const Color _navSelected = Color(0xFF512FED);
  static const Color _navUnselected = Color(0xFF8A8AA2);
  static const Color _iconColor = Color(0xFF4E4E4E);
  static const Color _labelColor = Color(0xFF4E4E4E);

  final String _name = "Sarah Khan";
  final String _handle = "@sarah.k";
  final String _avatar = "assets/images/ellipse_17_6.png";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),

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
                      "Settings",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.36.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  SizedBox(width: 40.w),
                ],
              ),

              SizedBox(height: 20.h),

              // Profile row
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileTabScreen(),
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: const Color(0xFFEDEDED),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24.r,
                        backgroundImage: AssetImage(_avatar),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _name,
                              style: TextStyle(
                                fontSize: 16.69.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textDark,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              _handle,
                              style: TextStyle(
                                fontSize: 11.81.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFFB1B0B5),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: AppColors.textGrey,
                        size: 22.sp,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              Text(
                "ACCOUNT",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textGrey,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 8.h),

              _SettingsTile(
                iconPath: 'assets/icons/privacy_icon.svg',
                label: "Privacy",
                iconWidth: 14.5,
                iconHeight: 16.45,
                color: _iconColor,
                onTap: () {},
              ),
              _SettingsTile(
                iconPath: 'assets/icons/notifications_icon.svg',
                label: "Notifications",
                iconWidth: 13.5,
                iconHeight: 17.74,
                color: _iconColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationsScreen(),
                    ),
                  );
                },
              ),
              _SettingsTile(
                iconPath: 'assets/icons/security_icon.svg',
                label: "Security",
                iconWidth: 14,
                iconHeight: 16.8,
                color: _iconColor,
                onTap: () {},
              ),
              _SettingsTile(
                iconPath: 'assets/icons/account_icon.svg',
                label: "Account",
                iconWidth: 12,
                iconHeight: 14.18,
                color: _iconColor,
                onTap: () {},
              ),

              SizedBox(height: 12.h),
              Divider(
                height: 1,
                thickness: 1.5,
                color: const Color(0xFFE5E4E4),
              ),
              SizedBox(height: 12.h),

              Text(
                "SUPPORT",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textGrey,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 8.h),

              _SettingsTile(
                iconPath: 'assets/icons/help_support_icon.svg',
                label: "Help & Support",
                iconWidth: 17,
                iconHeight: 17.01,
                color: _iconColor,
                onTap: () {},
              ),
              _SettingsTile(
                iconPath: 'assets/icons/about_icon.svg',
                label: "About TRYST",
                iconWidth: 17,
                iconHeight: 17.81,
                color: const Color(0xFF1C274C),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 87.h,
          decoration: BoxDecoration(
            color: const Color(0xFFF7F6F9),
            boxShadow: [
              BoxShadow(
                color: const Color(0x4DCFCFCF),
                offset: const Offset(0, -3),
                blurRadius: 7.4,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                iconPath: 'assets/icons/chat_tab_icon.svg',
                label: 'Chats',
                iconWidth: 19.2,
                iconHeight: 18.34,
                isSelected: _selectedTab == 0,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChatsScreen(),
                    ),
                  );
                },
              ),
              _NavItem(
                iconPath: 'assets/icons/discover_tab_icon.svg',
                label: 'Discover',
                iconWidth: 17.6,
                iconHeight: 17.26,
                isSelected: _selectedTab == 1,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DiscoverScreen(),
                    ),
                  );
                },
              ),
              _NavItem(
                iconPath: 'assets/icons/calls_tab_icon.svg',
                label: 'Calls',
                iconWidth: 17.0,
                iconHeight: 18.06,
                isSelected: _selectedTab == 2,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CallsScreen(),
                    ),
                  );
                },
              ),
              _NavItem(
                iconPath: 'assets/icons/profile_tab_icon.svg',
                label: 'Profile',
                iconWidth: 15.74,
                iconHeight: 18.34,
                isSelected: _selectedTab == 3,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileTabScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String iconPath;
  final String label;
  final double iconWidth;
  final double iconHeight;
  final Color color;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.iconPath,
    required this.label,
    required this.iconWidth,
    required this.iconHeight,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.5.h),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: iconWidth.w,
              height: iconHeight.h,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13.96.sp,
                  fontWeight: FontWeight.w500,
                  color: _SettingsScreenState._labelColor,
                ),
              ),
            ),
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

class _NavItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final double iconWidth;
  final double iconHeight;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.iconPath,
    required this.label,
    required this.iconWidth,
    required this.iconHeight,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? _SettingsScreenState._navSelected
        : _SettingsScreenState._navUnselected;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconPath,
            width: iconWidth.w,
            height: iconHeight.h,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}