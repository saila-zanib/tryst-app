import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/filters_bottom_sheet.dart';
import 'chat_conversation_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String _activeFilter = 'All';

  static const Color _subTextColor = Color(0xFF9FA1AF);

  @override
  void initState() {
    super.initState();
    // Start loading users after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<UserProvider>().listenToUsers();
    });
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return "?";
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  Widget _buildPeopleList() {
    final userProvider = context.watch<UserProvider>();
    final people = userProvider.users;

    if (userProvider.usersLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (userProvider.errorMessage != null && people.isEmpty) {
      return Center(child: Text(userProvider.errorMessage!));
    }

    if (people.isEmpty) {
      return Center(
        child: Text(
          "No other users yet",
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.textGrey,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: people.length,
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final user = people[index];
        final name = user.name.isNotEmpty ? user.name : "Unknown";

        return SizedBox(
          height: 59.h,
          child: Row(
            children: [
              CircleAvatar(
                radius: 29.5.r,
                backgroundColor: AppColors.primaryLight,
                child: Text(
                  _initials(name),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 13.04.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.13,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      user.username.isNotEmpty
                          ? "@${user.username}"
                          : "No username",
                      style: TextStyle(
                        fontSize: 10.71.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.11,
                        color: _subTextColor,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      user.bio.isNotEmpty ? user.bio : "No bio yet",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9.98.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.10,
                        color: _subTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatConversationScreen(
                        name: name,
                        otherUserId: user.uid,
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.primary),
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 6.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                ),
                child: Text(
                  "Connect",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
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
            left: 22.5.w,
            right: 24.5.w,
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
                    "Discover",
                    style: TextStyle(
                      fontSize: 23.38.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      showFiltersBottomSheet(
                        context,
                        initialFilter: _activeFilter,
                        onApply: (filter) {
                          setState(() => _activeFilter = filter);
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primary,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/filter_icon.svg',
                            width: 16.w,
                            height: 16.w,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "Filter",
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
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

              SizedBox(height: 20.h),

              Text(
                "People you might like",
                style: TextStyle(
                  fontSize: 14.33.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.14,
                  color: AppColors.textDark,
                ),
              ),

              SizedBox(height: 4.h),

              // People list - from UserProvider
              Expanded(child: _buildPeopleList()),
            ],
          ),
        ),
      ),
    );
  }
}