import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'add_members_screen.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController =
      TextEditingController();
  String? _selectedPrivacy;
  int _descriptionLength = 0;

  @override
  void initState() {
    super.initState();
    _descriptionController.addListener(() {
      setState(() {
        _descriptionLength = _descriptionController.text.length;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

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
          child: SingleChildScrollView(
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
                        "Create Group",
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

                SizedBox(height: 32.h),

                // Group icon with camera overlay
                Center(
                  child: Stack(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/group_avatar_bg.svg',
                            width: 120.w,
                            height: 120.w,
                          ),
                          SvgPicture.asset(
                            'assets/icons/group_icon.svg',
                            width: 56.w,
                            height: 56.w,
                            colorFilter: const ColorFilter.mode(
                              AppColors.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 4.h,
                        right: 4.w,
                        child: Container(
                          width: 32.w,
                          height: 32.w,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            size: 15.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 32.h),

                Text(
                  "Group Name",
                  style: TextStyle(
                    fontSize: 12.94.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  width: 327.w,
                  height: 54.h,
                  child: TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      hintText: "Enter group name",
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGrey,
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: Colors.grey[300]!,
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: Colors.grey[300]!,
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: AppColors.primary,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                Text(
                  "Description (Optional)",
                  style: TextStyle(
                    fontSize: 12.94.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 8.h),
                Stack(
                  children: [
                    TextField(
                      controller: _descriptionController,
                      maxLength: 120,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: "Tell members what this group is about",
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textGrey,
                        ),
                        contentPadding: EdgeInsets.fromLTRB(
                          16.w,
                          14.h,
                          16.w,
                          28.h,
                        ),
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: Colors.grey[300]!,
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: Colors.grey[300]!,
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8.h,
                      right: 12.w,
                      child: Text(
                        '$_descriptionLength/120',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                Text(
                  "Privacy",
                  style: TextStyle(
                    fontSize: 12.94.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 8.h),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 327.w,
                    height: 54.h,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 2,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _selectedPrivacy ?? "Select privacy",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: _selectedPrivacy != null
                              ? AppColors.textDark
                              : AppColors.textGrey,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 40.h),

                SizedBox(
                  width: 327.w,
                  height: 50.h,
                  child: PrimaryButton(
                    label: "Create Group",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddMembersScreen(),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}