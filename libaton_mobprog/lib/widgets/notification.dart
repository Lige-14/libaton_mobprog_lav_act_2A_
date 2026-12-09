import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class NotificationCard extends StatelessWidget {
  final String userName;
  final String message;
  final String time;
  final IconData icon;
  final bool isUnread;

  const NotificationCard({
    super.key,
    required this.userName,
    required this.message,
    required this.time,
    required this.icon,
    this.isUnread = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isUnread ? fbLightPrimary.withValues(alpha: 0.12) : Colors.white,
      margin: EdgeInsets.zero,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(14),
          vertical: ScreenUtil().setHeight(4),
        ),
        leading: CircleAvatar(
          backgroundColor: fbPrimary,
          child: Icon(icon, color: fbTextColorWhite),
        ),
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: userName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: ' $message'),
            ],
          ),
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: ScreenUtil().setHeight(4)),
          child: Text(time),
        ),
        trailing: isUnread
            ? Icon(Icons.circle, size: ScreenUtil().setSp(10), color: fbPrimary)
            : null,
      ),
    );
  }
}
