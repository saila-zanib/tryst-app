import 'package:flutter/material.dart';
import '../../constants/app_strings.dart';

class TimeUtils {
  TimeUtils._(); // no object needed, only static methods

  // "Online", "Last seen today at 10:30 PM", "Last seen 25/10/2026"
  static String onlineStatus(
    BuildContext context, {
    required bool isOnline,
    DateTime? lastSeen,
  }) {
    if (isOnline) return AppStrings.online;
    if (lastSeen == null) return AppStrings.offline;

    final time = TimeOfDay.fromDateTime(lastSeen).format(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final seenDay = DateTime(lastSeen.year, lastSeen.month, lastSeen.day);
    final daysAgo = today.difference(seenDay).inDays;

    if (daysAgo == 0) return "${AppStrings.lastSeenToday}$time";
    if (daysAgo == 1) return "${AppStrings.lastSeenYesterday}$time";
    return "${AppStrings.lastSeenOn}"
        "${lastSeen.day}/${lastSeen.month}/${lastSeen.year}";
  }
}