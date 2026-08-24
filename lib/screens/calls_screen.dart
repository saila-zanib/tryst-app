import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../widgets/app_bottom_nav.dart';
import 'chat_conversation_screen.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  int _selectedFilter = 0; // 0=All, 1=Voice, 2=Video

  final List<Map<String, dynamic>> _calls = [
    {
      'name': 'Ayesha Khan',
      'type': 'Outgoing Voice',
      'isMissed': false,
      'isVideo': false,
      'time': '10:30 AM',
      'avatar': 'assets/images/ellipse_17_1.png',
    },
    {
      'name': 'Hassan Ali',
      'type': 'Missed Video',
      'isMissed': true,
      'isVideo': true,
      'time': 'Yesterday',
      'avatar': 'assets/images/ellipse_17_2.png',
    },
    {
      'name': 'Zara Sheikh',
      'type': 'Outgoing Video',
      'isMissed': false,
      'isVideo': true,
      'time': 'Yesterday',
      'avatar': 'assets/images/ellipse_17_3.png',
    },
    {
      'name': 'Ali Raza',
      'type': 'Outgoing Voice',
      'isMissed': false,
      'isVideo': false,
      'time': '2 days ago',
      'avatar': 'assets/images/ellipse_17_4.png',
    },
    {
      'name': 'Maham Noor',
      'type': 'Missed Voice',
      'isMissed': true,
      'isVideo': false,
      'time': '2 days ago',
      'avatar': 'assets/images/ellipse_17_5.png',
    },
    {
      'name': 'Sara Khan',
      'type': 'Missed Voice',
      'isMissed': true,
      'isVideo': false,
      'time': 'Yesterday',
      'avatar': 'assets/images/ellipse_17_6.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Calls",
                    style: TextStyle(
                      fontSize: 24.08.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/icons/calls_header_icon.svg',
                    width: 22.w,
                    height: 22.w,
                    colorFilter: ColorFilter.mode(
                      AppColors.textDark,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 28.63.h),

              // Tabs: All / Voice / Video
              Row(
                children: [
                  _buildTab("All", 0),
                  SizedBox(width: 100.13.w),
                  _buildTab("Voice", 1),
                  SizedBox(width: 81.18.w),
                  _buildTab("Video", 2),
                ],
              ),

              SizedBox(height: 46.37.h),

              Text(
                "Recent",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),

              SizedBox(height: 25.h),

              // Calls list
              Expanded(
                child: ListView.separated(
                  itemCount: _calls.length,
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    final call = _calls[index];
                    final isMissed = call['isMissed'] as bool;
                    final isVideo = call['isVideo'] as bool;

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatConversationScreen(
                              name: call['name'] as String,
                              avatar: call['avatar'] as String,
                            ),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24.r,
                            backgroundColor: AppColors.primaryLight,
                            backgroundImage:
                                AssetImage(call['avatar'] as String),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  call['name'] as String,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Row(
                                  children: [
                                    Icon(
                                      isMissed
                                          ? Icons.call_missed
                                          : Icons.call_made,
                                      size: 13.sp,
                                      color: isMissed
                                          ? Colors.red
                                          : AppColors.textGrey,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      call['type'] as String,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: isMissed
                                            ? Colors.red
                                            : AppColors.textGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                call['time'] as String,
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: AppColors.textGrey,
                                ),
                              ),
                              SizedBox(height: 6.h),
                              SvgPicture.asset(
                                isVideo
                                    ? 'assets/icons/call_video_icon.svg'
                                    : 'assets/icons/call_voice_icon.svg',
                                width: isVideo ? 17.w : 15.w,
                                height: isVideo ? 11.h : 15.94.h,
                                colorFilter: ColorFilter.mode(
                                  AppColors.primary,
                                  BlendMode.srcIn,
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
      bottomNavigationBar: const AppBottomNavBar(selectedIndex: 2),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _selectedFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = index),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13.63.sp,
              fontWeight: FontWeight.w500,
              color: isSelected ? AppColors.primary : Colors.black,
            ),
          ),
          SizedBox(height: 4.h),
          Container(
            height: 2.h,
            width: 24.w,
            color: isSelected ? AppColors.primary : Colors.transparent,
          ),
        ],
      ),
    );
  }
}