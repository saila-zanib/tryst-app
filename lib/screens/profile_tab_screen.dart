import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import 'calls_screen.dart';
import 'chats_screen.dart';
import 'discover_screen.dart';
import 'settings_screen.dart';

class ProfileTabScreen extends StatefulWidget {
  const ProfileTabScreen({super.key});

  @override
  State<ProfileTabScreen> createState() => _ProfileTabScreenState();
}

class _ProfileTabScreenState extends State<ProfileTabScreen> {
  int _selectedTab = 3;

  static const Color _navSelected = Color(0xFF512FED);
  static const Color _navUnselected = Color(0xFF8A8AA2);
  static const Color _menuIconColor = Color(0xFF4E4E4E);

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
                      "Profile",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/profile_edit_icon.svg',
                      width: 15.w,
                      height: 16.h,
                      colorFilter: ColorFilter.mode(
                        AppColors.textDark,
                        BlendMode.srcIn,
                      ),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              // Avatar with camera overlay
              Stack(
                children: [
                  CircleAvatar(
                    radius: 58.5.r,
                    backgroundImage: AssetImage(_avatar),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 31.w,
                      height: 31.w,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                      child: Icon(
                        Icons.camera_alt,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              Text(
                _name,
                style: TextStyle(
                  fontSize: 20.36.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                _handle,
                style: TextStyle(
                  fontSize: 11.41.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFB1B0B5),
                ),
              ),

              SizedBox(height: 20.h),
              const Divider(height: 1),
              SizedBox(height: 6.h),

              // Menu items
              _MenuTile(
                iconPath: 'assets/icons/edit_profile_icon.svg',
                label: "Edit Profile",
                iconWidth: 14,
                iconHeight: 17.31,
                color: _menuIconColor,
                onTap: () {},
              ),
              _MenuTile(
                iconPath: 'assets/icons/shared_media_icon.svg',
                label: "Shared Media",
                iconWidth: 17,
                iconHeight: 17,
                color: _menuIconColor,
                onTap: () {},
              ),
              _MenuTile(
                iconPath: 'assets/icons/activity_icon.svg',
                label: "Activity",
                iconWidth: 17,
                iconHeight: 15,
                color: _menuIconColor,
                onTap: () {},
              ),
              _MenuTile(
                iconPath: 'assets/icons/help_support_icon.svg',
                label: "Help & Support",
                iconWidth: 18,
                iconHeight: 17.01,
                color: _menuIconColor,
                onTap: () {},
              ),

              SizedBox(height: 27.h),
              const Divider(height: 1),
              SizedBox(height: 12.h),

              _MenuTile(
                iconPath: 'assets/icons/logout_icon.svg',
                label: "Log Out",
                iconWidth: 20,
                iconHeight: 20,
                color: Colors.red,
                onTap: () {},
              ),

              const Spacer(),

              SizedBox(height: 12.h),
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
                onTap: () => setState(() => _selectedTab = 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final String iconPath;
  final String label;
  final double iconWidth;
  final double iconHeight;
  final Color? color;
  final VoidCallback onTap;

  const _MenuTile({
    required this.iconPath,
    required this.label,
    required this.iconWidth,
    required this.iconHeight,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: iconWidth.w,
              height: iconHeight.h,
              colorFilter: ColorFilter.mode(
                color ?? AppColors.textDark,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 14.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: color ?? AppColors.textDark,
              ),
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
        ? _ProfileTabScreenState._navSelected
        : _ProfileTabScreenState._navUnselected;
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