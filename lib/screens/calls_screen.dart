import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../core/utils/name_utils.dart';
import '../core/utils/time_utils.dart';
import '../models/call_model.dart';
import '../providers/call_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/app_snackbar.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  int _selectedFilter = 0; // 0=All, 1=Voice, 2=Video

  @override
  void initState() {
    super.initState();
    // Start loading calls and users after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CallProvider>().listenToCalls();
      context.read<UserProvider>().listenToUsers();
    });
  }

  // Calls shown for the selected tab
  List<CallModel> _filter(List<CallModel> calls) {
    if (_selectedFilter == 1) return calls.where((c) => !c.isVideo).toList();
    if (_selectedFilter == 2) return calls.where((c) => c.isVideo).toList();
    return calls;
  }

  Future<void> _callBack(CallModel call, String otherUserId) async {
    await context.read<CallProvider>().logCall(
          otherUserId: otherUserId,
          isVideo: call.isVideo,
        );
    if (!mounted) return;
    AppSnackBar.showInfo(context, AppStrings.callingNotAvailable);
  }

  Widget _buildCallList() {
    final callProvider = context.watch<CallProvider>();
    final userProvider = context.watch<UserProvider>();
    final currentUid = callProvider.currentUid;
    final calls = _filter(callProvider.calls);

    if (callProvider.callsLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (callProvider.errorMessage != null && calls.isEmpty) {
      return Center(child: Text(callProvider.errorMessage!));
    }

    if (calls.isEmpty) {
      return Center(
        child: Text(
          AppStrings.noCallsYet,
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.textGrey,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: calls.length,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        final call = calls[index];
        final otherUserId = call.otherUserId(currentUid);
        final otherUser = userProvider.getUserById(otherUserId);
        final name = (otherUser != null && otherUser.name.isNotEmpty)
            ? otherUser.name
            : AppStrings.unknown;

        final isOutgoing = call.isOutgoing(currentUid);
        final isMissed = !isOutgoing; // calls never connect yet
        final label = isOutgoing
            ? (call.isVideo ? AppStrings.outgoingVideo : AppStrings.outgoingVoice)
            : (call.isVideo ? AppStrings.missedVideo : AppStrings.missedVoice);

        return GestureDetector(
          onTap: () => _callBack(call, otherUserId),
          behavior: HitTestBehavior.opaque,
          child: Row(
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundColor: AppColors.primaryLight,
                child: Text(
                  NameUtils.initials(name),
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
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
                          isMissed ? Icons.call_missed : Icons.call_made,
                          size: 13.sp,
                          color: isMissed ? Colors.red : AppColors.textGrey,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: isMissed ? Colors.red : AppColors.textGrey,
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
                    TimeUtils.callTime(context, call.timestamp),
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.textGrey,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  SvgPicture.asset(
                    call.isVideo
                        ? 'assets/icons/call_video_icon.svg'
                        : 'assets/icons/call_voice_icon.svg',
                    width: call.isVideo ? 17.w : 15.w,
                    height: call.isVideo ? 11.h : 15.94.h,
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
    );
  }

  @override
  Widget build(BuildContext context) {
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

              // Calls list - from CallProvider
              Expanded(child: _buildCallList()),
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