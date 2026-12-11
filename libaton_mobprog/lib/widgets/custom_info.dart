import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class CustomInfo extends StatelessWidget {
  final String userName;
  final String message;
  final String time;
  final IconData icon;
  final bool isUnread;
  final String? imageUrl;

  const CustomInfo({
    super.key,
    required this.userName,
    required this.message,
    required this.time,
    required this.icon,
    this.isUnread = false,
    this.imageUrl,
  });

  Widget _buildAvatar() {
    const fallback = CircleAvatar(
      backgroundColor: fbPrimary,
      child: Icon(Icons.person, color: fbTextColorWhite),
    );

    final value = imageUrl?.trim() ?? '';
    if (value.isEmpty) return fallback;

    if (value.startsWith('assets/')) {
      return CircleAvatar(
        backgroundImage: AssetImage(value),
        onBackgroundImageError: (_, _) {},
        child: null,
      );
    }

    return CircleAvatar(
      backgroundImage: NetworkImage(value),
      onBackgroundImageError: (_, _) {},
      child: null,
    );
  }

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
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            _buildAvatar(),
            Positioned(
              right: -2,
              bottom: -2,
              child: CircleAvatar(
                radius: ScreenUtil().setSp(8),
                backgroundColor: fbPrimary,
                child: Icon(
                  icon,
                  size: ScreenUtil().setSp(9),
                  color: fbTextColorWhite,
                ),
              ),
            ),
          ],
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
