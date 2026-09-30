import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_colors.dart';
import '../widgets/attachment_bottom_sheet.dart';
import 'group_details_screen.dart';

class ChatConversationScreen extends StatefulWidget {
  final String name;
  final String otherUserId;

  const ChatConversationScreen({
    super.key,
    required this.name,
    required this.otherUserId,
  });

  @override
  State<ChatConversationScreen> createState() =>
      _ChatConversationScreenState();
}

class _ChatConversationScreenState extends State<ChatConversationScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isComposing = false;

  static const Color _messageTextColor = Color(0xFF525255);
  static const Color _timeTextColor = Color(0xFFAFAFAF);

  late final String _chatId;
  late final String _currentUid;

  @override
  void initState() {
    super.initState();
    _currentUid = FirebaseAuth.instance.currentUser!.uid;
    final ids = [_currentUid, widget.otherUserId]..sort();
    _chatId = ids.join('_');

    _controller.addListener(() {
      final hasText = _controller.text.trim().isNotEmpty;
      if (hasText != _isComposing) {
        setState(() => _isComposing = hasText);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return "?";
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    _controller.clear();

    final chatRef =
        FirebaseFirestore.instance.collection('chats').doc(_chatId);

    await chatRef.collection('messages').add({
      'text': text,
      'senderId': _currentUid,
      'timestamp': FieldValue.serverTimestamp(),
    });

    await chatRef.set({
      'participants': [_currentUid, widget.otherUserId],
      'lastMessage': text,
      'lastMessageTime': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  void _showAttachmentOptions() {
    AttachmentBottomSheet.show(
      context,
      onFilesTap: () {
        // TODO: open file picker
      },
      onGalleryTap: () {
        // TODO: open gallery picker
      },
      onCameraTap: () {
        // TODO: open camera
      },
    );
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
                              backgroundColor: AppColors.primaryLight,
                              child: Text(
                                _initials(widget.name),
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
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

            // Messages — live from Firestore
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('chats')
                    .doc(_chatId)
                    .collection('messages')
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text("Something went wrong: ${snapshot.error}"),
                    );
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final docs = snapshot.data!.docs;

                  if (docs.isEmpty) {
                    return Center(
                      child: Text(
                        "Say hello 👋",
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    reverse: true,
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final data =
                          docs[index].data() as Map<String, dynamic>;
                      final isMe = data['senderId'] == _currentUid;
                      final text = data['text'] as String? ?? "";
                      final timestamp = data['timestamp'] as Timestamp?;
                      final timeText = timestamp != null
                          ? TimeOfDay.fromDateTime(timestamp.toDate())
                              .format(context)
                          : "Sending...";

                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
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
                                text,
                                style: TextStyle(
                                  fontSize: 13.27.sp,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.13,
                                  color:
                                      isMe ? Colors.white : _messageTextColor,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                timeText,
                                style: TextStyle(
                                  fontSize: 8.57.sp,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.09,
                                  color:
                                      isMe ? Colors.white70 : _timeTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Footer with input bar
            Container(
              width: double.infinity,
              constraints: BoxConstraints(minHeight: 87.h),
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
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Message pill (emoji + text field + attachment)
                    Expanded(
                      child: Container(
                        constraints: BoxConstraints(
                          minHeight: 47.5.h,
                          maxHeight: 120.h,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEEDF1),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: const Color(0xFFF3F3F3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(bottom: 4.h),
                              child: SvgPicture.asset(
                                'assets/icons/emoji_icon.svg',
                                width: 18.w,
                                height: 18.w,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                minLines: 1,
                                maxLines: 5,
                                keyboardType: TextInputType.multiline,
                                textInputAction: TextInputAction.newline,
                                decoration: InputDecoration(
                                  hintText: "Type a message...",
                                  hintStyle: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.textGrey,
                                  ),
                                  border: InputBorder.none,
                                  isCollapsed: true,
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 6.h),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Padding(
                              padding: EdgeInsets.only(bottom: 4.h),
                              child: GestureDetector(
                                onTap: _showAttachmentOptions,
                                child: SvgPicture.asset(
                                  'assets/icons/attachment_icon.svg',
                                  width: 18.w,
                                  height: 18.w,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    // Standalone mic/send button
                    GestureDetector(
                      onTap: _isComposing ? _sendMessage : () {},
                      child: Container(
                        width: 47.5.h,
                        height: 47.5.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: Center(
                          child: _isComposing
                              ? Icon(
                                  Icons.send,
                                  color: Colors.white,
                                  size: 20.sp,
                                )
                              : SvgPicture.asset(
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