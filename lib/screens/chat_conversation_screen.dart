import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import 'group_details_screen.dart';

class ChatConversationScreen extends StatefulWidget {
  final String name;
  final String avatar;

  const ChatConversationScreen({
    super.key,
    required this.name,
    required this.avatar,
  });

  @override
  State<ChatConversationScreen> createState() =>
      _ChatConversationScreenState();
}

class _ChatConversationScreenState extends State<ChatConversationScreen> {
  final TextEditingController _controller = TextEditingController();

  static const Color _messageTextColor = Color(0xFF525255);
  static const Color _timeTextColor = Color(0xFFAFAFAF);

  final List<Map<String, dynamic>> _messages = [
    {'text': 'Hey!', 'time': '10:30 AM', 'isMe': false},
    {'text': "How's your day going?", 'time': '10:30 AM', 'isMe': false},
    {'text': 'Hey Ali!', 'time': '10:31 AM', 'isMe': true},
    {'text': 'Its going good, thanks!', 'time': '10:32 AM', 'isMe': true},
    {'text': "That's great to hear.", 'time': '10:33 AM', 'isMe': false},
    {'text': 'What are you up to?', 'time': '10:34 AM', 'isMe': false},
    {'text': 'Just working on a new project.', 'time': '10:35 AM', 'isMe': true},
    {'text': 'Nice! Tell me more about it.', 'time': '10:36 AM', 'isMe': false},
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top),

            // Header
            SizedBox(
              height: 41.h,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, size: 18.sp),
                      padding: EdgeInsets.zero,
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const GroupDetailsScreen(),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20.r,
                              backgroundImage: AssetImage(widget.avatar),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.name,
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  Text(
                                    "Online",
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      color: AppColors.textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const GroupDetailsScreen(),
                          ),
                        );
                      },
                      icon: Icon(Icons.more_vert, color: AppColors.textDark),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: 1),

            // Messages
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isMe = msg['isMe'] as bool;
                  return Align(
                    alignment:
                        isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12.h),
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 10.h,
                      ),
                      constraints: BoxConstraints(maxWidth: 260.w),
                      decoration: BoxDecoration(
                        color: isMe
                            ? AppColors.primary
                            : const Color(0xFFF0F0F3),
                        borderRadius: BorderRadius.circular(21.r),
                      ),
                      child: Column(
                        crossAxisAlignment: isMe
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg['text'] as String,
                            style: TextStyle(
                              fontSize: 13.27.sp,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.13,
                              color: isMe
                                  ? Colors.white
                                  : _messageTextColor,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            msg['time'] as String,
                            style: TextStyle(
                              fontSize: 8.57.sp,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.09,
                              color: isMe
                                  ? Colors.white70
                                  : _timeTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Footer with input bar
            Container(
              width: double.infinity,
              height: 87.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F6F9),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x4DCFCFCF),
                    offset: const Offset(0, -3),
                    blurRadius: 7.4,
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(15.w, 15.h, 16.5.w, 24.5.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Message pill (emoji + text field + attachment)
                    Expanded(
                      child: Container(
                        height: 47.5.h,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEEDF1),
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(
                            color: const Color(0xFFF3F3F3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/emoji_icon.svg',
                              width: 18.w,
                              height: 18.w,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  hintText: "Type a message...",
                                  hintStyle: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.textGrey,
                                  ),
                                  border: InputBorder.none,
                                  isCollapsed: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            SvgPicture.asset(
                              'assets/icons/attachment_icon.svg',
                              width: 18.w,
                              height: 18.w,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    // Standalone mic button
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 47.5.h,
                        height: 47.5.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/mic_icon.svg',
                            width: 18.w,
                            height: 18.w,
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}