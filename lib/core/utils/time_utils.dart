import 'package:flutter/material.dart';
import '../../constants/app_strings.dart';

class TimeUtils {
  TimeUtils._(); // no object needed, only static methods

  // How many days ago (0 = today, 1 = yesterday)
  static int _daysAgo(DateTime time) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(time.year, time.month, time.day);
    return today.difference(day).inDays;
  }

  // "Online", "Last seen today at 10:30 PM", "Last seen 25/10/2026"
  static String onlineStatus(
    BuildContext context, {
    required bool isOnline,
    DateTime? lastSeen,
  }) {
    if (isOnline) return AppStrings.online;
    if (lastSeen == null) return AppStrings.offline;

    final time = TimeOfDay.fromDateTime(lastSeen).format(context);
    final daysAgo = _daysAgo(lastSeen);

    if (daysAgo == 0) return "${AppStrings.lastSeenToday}$time";
    if (daysAgo == 1) return "${AppStrings.lastSeenYesterday}$time";
    return "${AppStrings.lastSeenOn}"
        "${lastSeen.day}/${lastSeen.month}/${lastSeen.year}";
  }

  // Call log time: "10:30 AM", "Yesterday", "25/10/2026"
  static String callTime(BuildContext context, DateTime? time) {
    if (time == null) return "";
    final daysAgo = _daysAgo(time);
    if (daysAgo == 0) return TimeOfDay.fromDateTime(time).format(context);
    if (daysAgo == 1) return AppStrings.yesterday;
    return "${time.day}/${time.month}/${time.year}";
  }
}