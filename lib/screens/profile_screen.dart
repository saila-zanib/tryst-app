import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'select_interests_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _bioController = TextEditingController();
  int _bioLength = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _bioController.addListener(() {
      setState(() {
        _bioLength = _bioController.text.length;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _saveProfile() async {
    final name = _nameController.text.trim();
    final username = _usernameController.text.trim();
    final bio = _bioController.text.trim();

    if (name.isEmpty || username.isEmpty) {
      _showMessage("Please enter your name and username");
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _showMessage("No logged in user found");
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'name': name,
        'username': username,
        'bio': bio,
        'email': user.email,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SelectInterestsScreen(),
        ),
      );
    } catch (e) {
      if (mounted) _showMessage("Failed to save profile: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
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
            top: MediaQuery.of(context).padding.top + 8.h,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, size: 22.sp),
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                ),

                SizedBox(height: 16.h),

                Center(
                  child: Column(
                    children: [
                      Text(
                        "Complete Your Profile",
                        style: TextStyle(
                          fontSize: 20.67.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        "Add a few details to help others\nknow you better.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF646489),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                Center(
                  child: SvgPicture.asset(
                    'assets/icons/profile_avatar.svg',
                    width: 90.w,
                    height: 90.w,
                  ),
                ),

                SizedBox(height: 24.h),

                Text(
                  "Full Name",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.94.sp,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6.h),
                TextField(
                  controller: _nameController,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                  decoration: InputDecoration(
                    hintText: "Enter your full name",
                    hintStyle: TextStyle(
                        fontSize: 14.sp, color: AppColors.textGrey),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 14.h),
                  ),
                ),

                SizedBox(height: 16.h),

                Text(
                  "Username",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.94.sp,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6.h),
                TextField(
                  controller: _usernameController,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                  decoration: InputDecoration(
                    hintText: "Enter username",
                    hintStyle: TextStyle(
                        fontSize: 14.sp, color: AppColors.textGrey),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 14.h),
                  ),
                ),

                SizedBox(height: 16.h),

                Text(
                  "Bio (optional)",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.94.sp,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6.h),
                Stack(
                  children: [
                    TextField(
                      controller: _bioController,
                      maxLines: 4,
                      maxLength: 120,
                      style: TextStyle(
                          fontSize: 14.sp, color: AppColors.textDark),
                      decoration: InputDecoration(
                        hintText: "Tell us about yourself",
                        hintStyle: TextStyle(
                            fontSize: 14.sp, color: AppColors.textGrey),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 14.h),
                        counterText: "",
                      ),
                    ),
                    Positioned(
                      bottom: 8.h,
                      right: 12.w,
                      child: Text(
                        "$_bioLength/120",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24.h),

                PrimaryButton(
                  label: _isLoading ? "Saving..." : "Continue",
                  onPressed: () {
                    if (_isLoading) return;
                    _saveProfile();
                  },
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