import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/app_snackbar.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  int _selectedFilter = 0; // 0=All, 1=Voice, 2=Video

  // Dummy data until real calling is added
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

  // Calls shown for the selected tab
  List<Map<String, dynamic>> get _filteredCalls {
    if (_selectedFilter == 1) {
      return _calls.where((call) => call['isVideo'] == false).toList();
    }
    if (_selectedFilter == 2) {
      return _calls.where((call) => call['isVideo'] == true).toList();
    }
    return _calls;
  }

  @override
  Widget build(BuildContext context) {
    final calls = _filteredCalls;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: 24.w,
            right: 24.w,
            top: MediaQuery.of(context).padding.top + 12.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.calls,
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
                  _buildTab(AppStrings.all, 0),
                  SizedBox(width: 50.w),
                  _buildTab(AppStrings.voice, 1),
                  SizedBox(width: 40.w),
                  _buildTab(AppStrings.video, 2),
                ],
              ),

              SizedBox(height: 24.h),

              Text(
                AppStrings.recent,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),

              SizedBox(height: 4.h),

              // Calls list
              Expanded(
                child: calls.isEmpty
                    ? Center(
                        child: Text(
                          AppStrings.noCallsYet,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.textGrey,
                          ),
                        ),
                      )
                    : ListView.separated(
                        itemCount: calls.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 16.h),
                        itemBuilder: (context, index) {
                          final call = calls[index];
                          final isMissed = call['isMissed'] as bool;
                          final isVideo = call['isVideo'] as bool;

                          return GestureDetector(
                            onTap: () {
                              AppSnackBar.showInfo(
                                context,
                                AppStrings.callingNotAvailable,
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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