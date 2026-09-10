import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class AttachmentOptionData {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  AttachmentOptionData({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}

class AttachmentBottomSheet extends StatelessWidget {
  final List<AttachmentOptionData> options;

  const AttachmentBottomSheet({
    super.key,
    required this.options,
  });

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onFilesTap,
    required VoidCallback onGalleryTap,
    required VoidCallback onCameraTap,
  }) {
    final options = [
      AttachmentOptionData(
        icon: Icons.insert_drive_file_outlined,
        label: "Files",
        onTap: onFilesTap,
      ),
      AttachmentOptionData(
        icon: Icons.photo_outlined,
        label: "Gallery",
        onTap: onGalleryTap,
      ),
      AttachmentOptionData(
        icon: Icons.camera_alt_outlined,
        label: "Camera",
        onTap: onCameraTap,
      ),
    ];

    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) => AttachmentBottomSheet(options: options),
    );
  }

  /// Use this to show a sheet with a custom/dynamic list of options
  /// (e.g. more than 3 options, or options that change based on context).
  static Future<void> showCustom(
    BuildContext context, {
    required List<AttachmentOptionData> options,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) => AttachmentBottomSheet(options: options),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            SizedBox(height: 12.h),
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 24.h),

            // Options row — built dynamically from the list
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(options.length, (index) {
                  final option = options[index];
                  final isLast = index == options.length - 1;
                  return Padding(
                    padding: EdgeInsets.only(right: isLast ? 0 : 32.w),
                    child: _AttachmentOption(
                      icon: option.icon,
                      label: option.label,
                      onTap: () {
                        Navigator.pop(context);
                        option.onTap();
                      },
                    ),
                  );
                }),
              ),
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
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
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