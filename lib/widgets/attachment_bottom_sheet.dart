import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class AttachmentBottomSheet extends StatelessWidget {
  final VoidCallback onFilesTap;
  final VoidCallback onGalleryTap;
  final VoidCallback onCameraTap;

  const AttachmentBottomSheet({
    super.key,
    required this.onFilesTap,
    required this.onGalleryTap,
    required this.onCameraTap,
  });

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onFilesTap,
    required VoidCallback onGalleryTap,
    required VoidCallback onCameraTap,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => AttachmentBottomSheet(
        onFilesTap: onFilesTap,
        onGalleryTap: onGalleryTap,
        onCameraTap: onCameraTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _AttachmentOption(
              icon: Icons.insert_drive_file_outlined,
              label: "Files",
              onTap: () {
                Navigator.pop(context);
                onFilesTap();
              },
            ),
            _AttachmentOption(
              icon: Icons.photo_outlined,
              label: "Gallery",
              onTap: () {
                Navigator.pop(context);
                onGalleryTap();
              },
            ),
            _AttachmentOption(
              icon: Icons.camera_alt_outlined,
              label: "Camera",
              onTap: () {
                Navigator.pop(context);
                onCameraTap();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AttachmentOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _AttachmentOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 55.w,
            height: 55.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFEEEDF1),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}