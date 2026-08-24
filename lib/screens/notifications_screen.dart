import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/app_bottom_nav.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedFilter = 0; // 0=All, 1=Messages, 2=Mentions, 3=Groups

  final List<String> _filters = ['All', 'Messages', 'Mentions', 'Groups'];

  final List<Map<String, dynamic>> _notifications = [
    {
      'name': 'Ayesha Khan',
      'text': 'Sent you a message',
      'time': '2m',
      'unread': true,
      'avatar': 'assets/images/ellipse_17_1.png',
    },
    {
      'name': 'Hassan Ali',
      'text': 'Mentioned you in a comment',
      'time': '15m',
      'unread': true,
      'avatar': 'assets/images/ellipse_17_2.png',
    },
    {
      'name': 'Zara Sheikh',
      'text': 'Sent you a voice message',
      'time': '1h',
      'unread': false,
      'avatar': 'assets/images/ellipse_17_3.png',
    },
    {
      'name': 'Ali Raza',
      'text': 'Reacted to your message',
      'time': '3h',
      'unread': false,
      'avatar': 'assets/images/ellipse_17_4.png',
    },
    {
      'name': 'Maham Noor',
      'text': 'Missed voice call',
      'time': '1d',
      'unread': false,
      'avatar': 'assets/images/ellipse_17_5.png',
    },
    {
      'name': 'Sara Khan',
      'text': 'Missed voice message',
      'time': '5d',
      'unread': false,
      'avatar': 'assets/images/ellipse_17_6.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12.h),

            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back_ios, size: 18.sp),
                    padding: EdgeInsets.zero,
                  ),
                  Expanded(
                    child: Text(
                      "Notifications",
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
            ),

            SizedBox(height: 16.h),

            // Filter tabs
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: List.generate(_filters.length, (index) {
                  final isSelected = _selectedFilter == index;
                  return Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedFilter = index),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          _filters[index],
                          style: TextStyle(
                            fontSize: 12.62.sp,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF8C8C8C),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: 12.h),

            // Notifications list
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: _notifications.length,
                separatorBuilder: (context, index) => SizedBox(height: 20.h),
                itemBuilder: (context, index) {
                  final notif = _notifications[index];
                  final isUnread = notif['unread'] as bool;

                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    decoration: BoxDecoration(
                      color: isUnread
                          ? const Color(0xFFEDE6FF)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: SizedBox(
                      height: 59.h,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 29.5.r,
                            backgroundImage:
                                AssetImage(notif['avatar'] as String),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  notif['name'] as String,
                                  style: TextStyle(
                                    fontSize: 13.04.sp,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.13,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  notif['text'] as String,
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
                                notif['time'] as String,
                                style: TextStyle(
                                  fontSize: 10.93.sp,
                                  color: AppColors.textGrey,
                                ),
                              ),
                              if (isUnread) ...[
                                SizedBox(height: 6.h),
                                Container(
                                  width: 8.w,
                                  height: 8.w,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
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
      bottomNavigationBar: const AppBottomNavBar(selectedIndex: 3),
    );
  }
}