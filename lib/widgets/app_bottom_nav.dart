import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../screens/chats_screen.dart';
import '../screens/discover_screen.dart';
import '../screens/calls_screen.dart';
import '../screens/profile_tab_screen.dart';

class AppBottomNavBar extends StatelessWidget {
  final int selectedIndex;

  const AppBottomNavBar({super.key, required this.selectedIndex});

  static const Color navSelected = Color(0xFF512FED);
  static const Color navUnselected = Color(0xFF8A8AA2);

  void _navigate(BuildContext context, int index) {
    if (index == selectedIndex) return;
    Widget destination;
    switch (index) {
      case 0:
        destination = const ChatsScreen();
        break;
      case 1:
        destination = const DiscoverScreen();
        break;
      case 2:
        destination = const CallsScreen();
        break;
      case 3:
      default:
        destination = const ProfileTabScreen();
        break;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
              isSelected: selectedIndex == 0,
              onTap: () => _navigate(context, 0),
            ),
            _NavItem(
              iconPath: 'assets/icons/discover_tab_icon.svg',
              label: 'Discover',
              iconWidth: 17.6,
              iconHeight: 17.26,
              isSelected: selectedIndex == 1,
              onTap: () => _navigate(context, 1),
            ),
            _NavItem(
              iconPath: 'assets/icons/calls_tab_icon.svg',
              label: 'Calls',
              iconWidth: 17.0,
              iconHeight: 18.06,
              isSelected: selectedIndex == 2,
              onTap: () => _navigate(context, 2),
            ),
            _NavItem(
              iconPath: 'assets/icons/profile_tab_icon.svg',
              label: 'Profile',
              iconWidth: 15.74,
              iconHeight: 18.34,
              isSelected: selectedIndex == 3,
              onTap: () => _navigate(context, 3),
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
        ? AppBottomNavBar.navSelected
        : AppBottomNavBar.navUnselected;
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