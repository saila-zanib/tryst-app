import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class FiltersBottomSheet extends StatefulWidget {
  final String initialFilter;
  final ValueChanged<String>? onApply;

  const FiltersBottomSheet({
    super.key,
    this.initialFilter = 'All',
    this.onApply,
  });

  @override
  State<FiltersBottomSheet> createState() => _FiltersBottomSheetState();
}

class _FiltersBottomSheetState extends State<FiltersBottomSheet> {
  late String _selected;

  final List<String> _options = ['All', 'Nearby', 'New', 'Online'];

  @override
  void initState() {
    super.initState();
    _selected = widget.initialFilter;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 410.h,
      padding: EdgeInsets.fromLTRB(36.w, 19.h, 36.w, 32.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F6F9),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                // Drag handle
                Container(
                  width: 52.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDBDBDB),
                    borderRadius: BorderRadius.circular(100.r),
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                ),

                SizedBox(height: 17.h),

                Text(
                  "Filters",
                  style: TextStyle(
                    fontSize: 18.25.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.18,
                    color: AppColors.textDark,
                  ),
                ),

                SizedBox(height: 16.h),

                // Options
                ..._options.map((option) {
                  final isSelected = _selected == option;
                  return InkWell(
                    onTap: () => setState(() => _selected = option),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 11.h),
                      child: Row(
                        children: [
                          Container(
                            width: 20.w,
                            height: 20.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.grey[400]!,
                                width: 1.5,
                              ),
                            ),
                            child: isSelected
                                ? Center(
                                    child: Container(
                                      width: 10.w,
                                      height: 10.w,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          SizedBox(width: 12.w),
                          Text(
                            option,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),

            // Reset / Apply buttons
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 49.h,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() => _selected = 'All');
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(
                          color: Color(0xFFE9E9E9),
                          width: 1.93,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9.66.r),
                        ),
                      ),
                      child: Text(
                        "Reset",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: SizedBox(
                    height: 49.h,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onApply?.call(_selected);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9.66.r),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        "Apply",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void showFiltersBottomSheet(
  BuildContext context, {
  String initialFilter = 'All',
  ValueChanged<String>? onApply,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => FiltersBottomSheet(
      initialFilter: initialFilter,
      onApply: onApply,
    ),
  );
}