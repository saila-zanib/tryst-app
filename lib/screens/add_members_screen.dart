import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'group_details_screen.dart';

class AddMembersScreen extends StatefulWidget {
  const AddMembersScreen({super.key});

  @override
  State<AddMembersScreen> createState() => _AddMembersScreenState();
}

class _AddMembersScreenState extends State<AddMembersScreen> {
  final List<Map<String, dynamic>> _users = [
    {
      'name': 'Ayesha Khan',
      'handle': '@ayesha.khan',
      'avatar': 'assets/images/ellipse_17_1.png',
      'selected': true,
    },
    {
      'name': 'Hassan Ali',
      'handle': '@hassan.ali',
      'avatar': 'assets/images/ellipse_17_2.png',
      'selected': true,
    },
    {
      'name': 'Zara Sheikh',
      'handle': '@zara.s',
      'avatar': 'assets/images/ellipse_17_3.png',
      'selected': true,
    },
    {
      'name': 'Ali Raza',
      'handle': '@ali.raza',
      'avatar': 'assets/images/ellipse_17_4.png',
      'selected': false,
    },
    {
      'name': 'Maham Noor',
      'handle': '@maham.n',
      'avatar': 'assets/images/ellipse_17_5.png',
      'selected': false,
    },
    {
      'name': 'Sara Khan',
      'handle': '@sara.k',
      'avatar': 'assets/images/ellipse_17_6.png',
      'selected': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 12.h),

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
                      "Add Members",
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

            // Search bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                height: 41.h,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F3F6),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, size: 18.sp, color: AppColors.textGrey),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search users",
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
            ),

            SizedBox(height: 16.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Suggested",
                  style: TextStyle(
                    fontSize: 13.04.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.13,
                    color: const Color(0xFF989898),
                  ),
                ),
              ),
            ),

            SizedBox(height: 12.h),

            // User list
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: _users.length,
                separatorBuilder: (context, index) => SizedBox(height: 20.h),
                itemBuilder: (context, index) {
                  final user = _users[index];
                  final isSelected = user['selected'] as bool;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _users[index]['selected'] = !isSelected;
                      });
                    },
                    behavior: HitTestBehavior.opaque,
                    child: SizedBox(
                      height: 59.h,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 29.5.r,
                            backgroundImage: AssetImage(user['avatar'] as String),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  user['name'] as String,
                                  style: TextStyle(
                                    fontSize: 13.04.sp,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.13,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  user['handle'] as String,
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
                          Container(
                            width: 24.w,
                            height: 24.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.transparent,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.grey[400]!,
                                width: 1.5,
                              ),
                            ),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    size: 14.sp,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Next button
            Padding(
              padding: EdgeInsets.fromLTRB(11.w, 12.h, 41.w, 24.h),
              child: SizedBox(
                width: 327.w,
                height: 50.h,
                child: PrimaryButton(
                  label: "Next",
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GroupDetailsScreen(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}