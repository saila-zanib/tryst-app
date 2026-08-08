import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  int _selectedTab = 0;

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
                    onPressed: () {},
                    icon: SvgPicture.asset(
                      'assets/icons/edit_icon.svg',
                      width: 22.w,
                      height: 22.w,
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
                      width: 20.w,
                      height: 20.w,
                      colorFilter: ColorFilter.mode(
                        AppColors.textGrey,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      "Search people",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGrey,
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
                  separatorBuilder: (context, index) => SizedBox(height: 4.h),
                  itemBuilder: (context, index) {
                    final chat = _chats[index];
                    final unread = chat['unread'] as int;
                    final hasUnread = unread > 0;

                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24.r,
                            backgroundColor: AppColors.primaryLight,
                            backgroundImage:
                                AssetImage(chat['avatar'] as String),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chat['name'] as String,
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  chat['message'] as String,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.textGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                chat['time'] as String,
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: AppColors.textGrey,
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
                                    borderRadius: BorderRadius.circular(10.r),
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
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.grey[200]!, width: 1),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                iconPath: 'assets/icons/chat_tab_icon.svg',
                label: 'Chats',
                isSelected: _selectedTab == 0,
                onTap: () => setState(() => _selectedTab = 0),
              ),
              _NavItem(
                iconPath: 'assets/icons/discover_tab_icon.svg',
                label: 'Discover',
                isSelected: _selectedTab == 1,
                onTap: () => setState(() => _selectedTab = 1),
              ),
              _NavItem(
                iconPath: 'assets/icons/calls_tab_icon.svg',
                label: 'Calls',
                isSelected: _selectedTab == 2,
                onTap: () => setState(() => _selectedTab = 2),
              ),
              _NavItem(
                iconPath: 'assets/icons/profile_tab_icon.svg',
                label: 'Profile',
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

class _NavItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.iconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.textGrey;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconPath,
            width: 22.w,
            height: 22.w,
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