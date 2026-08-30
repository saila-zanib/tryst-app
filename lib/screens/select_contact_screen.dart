import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import 'chat_conversation_screen.dart';

class SelectContactScreen extends StatefulWidget {
  const SelectContactScreen({super.key});

  @override
  State<SelectContactScreen> createState() => _SelectContactScreenState();
}

class _SelectContactScreenState extends State<SelectContactScreen> {
  final List<Map<String, dynamic>> _contacts = const [
    {
      'name': 'Ayesha Khan',
      'handle': '@ayesha.khan',
      'avatar': 'assets/images/ellipse_17_1.png',
    },
    {
      'name': 'Hassan Ali',
      'handle': '@hassan.ali',
      'avatar': 'assets/images/ellipse_17_2.png',
    },
    {
      'name': 'Zara Sheikh',
      'handle': '@zara.s',
      'avatar': 'assets/images/ellipse_17_3.png',
    },
    {
      'name': 'Ali Raza',
      'handle': '@ali.raza',
      'avatar': 'assets/images/ellipse_17_4.png',
    },
    {
      'name': 'Maham Noor',
      'handle': '@maham.n',
      'avatar': 'assets/images/ellipse_17_5.png',
    },
    {
      'name': 'Sara Khan',
      'handle': '@sara.k',
      'avatar': 'assets/images/ellipse_17_6.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: MediaQuery.of(context).padding.top + 12.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                      "New Chat",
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

              SizedBox(height: 16.h),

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

              SizedBox(height: 20.h),

              // Contact list
              Expanded(
                child: ListView.separated(
                  itemCount: _contacts.length,
                  separatorBuilder: (context, index) => SizedBox(height: 20.h),
                  itemBuilder: (context, index) {
                    final contact = _contacts[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatConversationScreen(
                              name: contact['name'] as String,
                              avatar: contact['avatar'] as String,
                            ),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 27.5.r,
                            backgroundColor: AppColors.primaryLight,
                            backgroundImage:
                                AssetImage(contact['avatar'] as String),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  contact['name'] as String,
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  contact['handle'] as String,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.textGrey,
                                  ),
                                ),
                              ],
                            ),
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
}