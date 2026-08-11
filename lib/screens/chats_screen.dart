import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import 'calls_screen.dart';
import 'chat_conversation_screen.dart';
import 'create_group_screen.dart';
import 'discover_screen.dart';
import 'profile_tab_screen.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  int _selectedTab = 0;

  static const Color _navSelected = Color(0xFF512FED);
  static const Color _navUnselected = Color(0xFF8A8AA2);
  static const Color _timeColor = Color(0xFF9FA1AF);

  final List<Map<String, dynamic>> _chats = [
    {
      'name': 'Ayesha Khan',
      'message': 'Hey! How are you?',
      'time': '10:30 AM',
      'unread': 2,
      'avatar': 'assets/images/ellipse_17_1.png',
    },
    {
      'name': 'Hassan Ali',
      'message': 'That sounds great!',
      'time': '9:15 AM',
      'unread': 1,
      'avatar': 'assets/images/ellipse_17_2.png',
    },
    {
      'name': 'Zara Sheikh',
      'message': "Let's catch up soon!",
      'time': 'Yesterday',
      'unread': 0,
      'avatar': 'assets/images/ellipse_17_3.png',
    },
    {
      'name': 'Ali Raza',
      'message': '📷 Photo',
      'time': 'Yesterday',
      'unread': 0,
      'avatar': 'assets/images/ellipse_17_4.png',
    },
    {
      'name': 'Maham Noor',
      'message': 'Thank you!',
      'time': 'Mon',
      'unread': 0,
      'avatar': 'assets/images/ellipse_17_5.png',
    },
    {
      'name': 'Sara Khan',
      'message': 'Hello!',
      'time': 'Sun',
      'unread': 0,
      'avatar': 'assets/images/ellipse_17_6.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Chats",
                    style: TextStyle(
                      fontSize: 24.08.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateGroupScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/edit_icon.svg',
                      width: 18.w,
                      height: 19.h,
                      colorFilter: ColorFilter.mode(
                        AppColors.textDark,
                        BlendMode.srcIn,
                      ),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              // Search bar
              Container(
                height: 41.h,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F3F6),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/search_icon.svg',
                      width: 12.w,
                      height: 11.78.h,
                      colorFilter: ColorFilter.mode(
                        AppColors.textGrey,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search people",
                          hintStyle: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textGrey,
                          ),
                          border: InputBorder.none,
                          isCollapsed: true,
                        ),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12.h),

              // Chat list
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.only(top: 8.h),
                  itemCount: _chats.length,
                  separatorBuilder: (context, index) => SizedBox(height: 20.h),
                  itemBuilder: (context, index) {
                    final chat = _chats[index];
                    final unread = chat['unread'] as int;
                    final hasUnread = unread > 0;

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatConversationScreen(
                              name: chat['name'] as String,
                              avatar: chat['avatar'] as String,
                            ),
                          ),
                        );
                      },
                      child: SizedBox(
                        height: 59.h,
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 29.5.r,
                              backgroundColor: AppColors.primaryLight,
                              backgroundImage:
                                  AssetImage(chat['avatar'] as String),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    chat['name'] as String,
                                    style: TextStyle(
                                      fontSize: 13.04.sp,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.13,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    chat['message'] as String,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.93.sp,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.11,
                                      color: const Color(0xFF9FA1AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  chat['time'] as String,
                                  style: TextStyle(
                                    fontSize: 10.93.sp,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -0.11,
                                    color: _timeColor,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                                if (hasUnread)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6.w,
                                      vertical: 2.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius:
                                          BorderRadius.circular(10.r),
                                    ),
                                    constraints: BoxConstraints(
                                      minWidth: 18.w,
                                    ),
                                    child: Text(
                                      '$unread',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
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
                onTap: () => setState(() => _selectedTab = 0),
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
        ? _ChatsScreenState._navSelected
        : _ChatsScreenState._navUnselected;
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