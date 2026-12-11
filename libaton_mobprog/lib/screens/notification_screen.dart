import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const notifications = <CustomInfo>[
      CustomInfo(
        userName: 'Ayessa Dionisio',
        message: 'liked your post.',
        time: '2 minutes ago',
        icon: Icons.thumb_up,
        isUnread: true,
        imageUrl: '',
      ),
      CustomInfo(
        userName: 'Marco Reyes',
        message: 'commented on your photo.',
        time: '15 minutes ago',
        icon: Icons.comment,
        isUnread: true,
      ),
      CustomInfo(
        userName: 'Mia Santos',
        message: 'mentioned you in a comment.',
        time: '1 hour ago',
        icon: Icons.alternate_email,
        isUnread: true,
      ),
      CustomInfo(
        userName: 'Paolo Cruz',
        message: 'sent you a friend request.',
        time: '2 hours ago',
        icon: Icons.person_add,
      ),
      CustomInfo(
        userName: 'Ella Garcia',
        message: 'liked your photo.',
        time: '3 hours ago',
        icon: Icons.thumb_up,
      ),
      CustomInfo(
        userName: 'Noah Flores',
        message: 'commented: "This looks great!"',
        time: '5 hours ago',
        icon: Icons.comment,
      ),
      CustomInfo(
        userName: 'Sofia Mendoza',
        message: 'shared your post.',
        time: 'Yesterday',
        icon: Icons.share,
      ),
      CustomInfo(
        userName: 'Liam Torres',
        message: 'liked your post.',
        time: 'Yesterday',
        icon: Icons.thumb_up,
      ),
      CustomInfo(
        userName: 'Isabel Ramos',
        message: 'started following you.',
        time: 'Yesterday',
        icon: Icons.person_add,
      ),
      CustomInfo(
        userName: 'Jerico Libaton',
        message: 'mentioned you in a post.',
        time: 'Yesterday',
        icon: Icons.alternate_email,
      ),
      CustomInfo(
        userName: 'Mia Santos',
        message: 'liked your comment.',
        time: '2 days ago',
        icon: Icons.thumb_up,
      ),
      CustomInfo(
        userName: 'Marco Reyes',
        message: 'shared a memory with you.',
        time: '2 days ago',
        icon: Icons.photo,
      ),
      CustomInfo(
        userName: 'Paolo Cruz',
        message: 'reacted to your post.',
        time: '3 days ago',
        icon: Icons.favorite,
      ),
      CustomInfo(
        userName: 'Ella Garcia',
        message: 'invited you to an event.',
        time: '3 days ago',
        icon: Icons.event,
      ),
      CustomInfo(
        userName: 'Noah Flores',
        message: 'commented on your post.',
        time: '4 days ago',
        icon: Icons.comment,
      ),
      CustomInfo(
        userName: 'Sofia Mendoza',
        message: 'liked your photo.',
        time: '4 days ago',
        icon: Icons.thumb_up,
      ),
      CustomInfo(
        userName: 'Liam Torres',
        message: 'sent you a friend request.',
        time: '5 days ago',
        icon: Icons.person_add,
      ),
      CustomInfo(
        userName: 'Isabel Ramos',
        message: 'mentioned you in a comment.',
        time: '5 days ago',
        icon: Icons.alternate_email,
      ),
      CustomInfo(
        userName: 'Ayessa Dionisio',
        message: 'shared your photo.',
        time: '6 days ago',
        icon: Icons.share,
      ),
      CustomInfo(
        userName: 'Jerico Libaton',
        message: 'liked your post.',
        time: '1 week ago',
        icon: Icons.thumb_up,
      ),
    ];

    return ListView.separated(
      padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
      itemCount: notifications.length,
      itemBuilder: (context, index) => notifications[index],
      separatorBuilder: (context, index) =>
          SizedBox(height: ScreenUtil().setHeight(6)),
    );
  }
}
