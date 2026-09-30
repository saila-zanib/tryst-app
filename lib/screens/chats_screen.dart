import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_colors.dart';
import 'chat_conversation_screen.dart';
import '../widgets/chat_options_bottom_sheet.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  static const Color _timeColor = Color(0xFF9FA1AF);

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return "?";
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  String _formatTime(Timestamp? timestamp, BuildContext context) {
    if (timestamp == null) return "";
    return TimeOfDay.fromDateTime(timestamp.toDate()).format(context);
  }

  @override
  Widget build(BuildContext context) {
    final currentUid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.w,
            right: 16.w,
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
                    "Chats",
                    style: TextStyle(
                      fontSize: 24.08.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      showChatOptionsBottomSheet(context);
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/edit_icon.svg',
                      width: 18.w,
                      height: 19.h,
                      colorFilter: ColorFilter.mode(
                        AppColors.textDark,
                        BlendMode.srcIn,
                      ),
                    ),
                    padding: EdgeInsets.zero,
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

              SizedBox(height: 12.h),

              // Chat list — live from Firestore
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('chats')
                      .where('participants', arrayContains: currentUid)
                      .orderBy('lastMessageTime', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child:
                            Text("Something went wrong: ${snapshot.error}"),
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final chatDocs = snapshot.data!.docs;

                    if (chatDocs.isEmpty) {
                      return Center(
                        child: Text(
                          "No chats yet. Go to Discover to start one.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.textGrey,
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: EdgeInsets.only(top: 8.h),
                      itemCount: chatDocs.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 20.h),
                      itemBuilder: (context, index) {
                        final chatDoc = chatDocs[index];
                        final chatData =
                            chatDoc.data() as Map<String, dynamic>;
                        final participants = List<String>.from(
                            chatData['participants'] as List);
                        final otherUserId =
                            participants.firstWhere((id) => id != currentUid);
                        final lastMessage =
                            (chatData['lastMessage'] as String?) ?? "";
                        final lastMessageTime =
                            chatData['lastMessageTime'] as Timestamp?;

                        return FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance
                              .collection('users')
                              .doc(otherUserId)
                              .get(),
                          builder: (context, userSnapshot) {
                            String name = "Unknown";
                            if (userSnapshot.hasData &&
                                userSnapshot.data!.exists) {
                              final userData = userSnapshot.data!.data()
                                  as Map<String, dynamic>;
                              name = (userData['name'] as String?) ??
                                  "Unknown";
                            }

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ChatConversationScreen(
                                      name: name,
                                      otherUserId: otherUserId,
                                    ),
                                  ),
                                );
                              },
                              behavior: HitTestBehavior.opaque,
                              child: SizedBox(
                                height: 59.h,
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 29.5.r,
                                      backgroundColor:
                                          AppColors.primaryLight,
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                            lastMessage,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 10.93.sp,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: -0.11,
                                              color:
                                                  const Color(0xFF9FA1AF),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      _formatTime(lastMessageTime, context),
                                      style: TextStyle(
                                        fontSize: 10.93.sp,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -0.11,
                                        color: _timeColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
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