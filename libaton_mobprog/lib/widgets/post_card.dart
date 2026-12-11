import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
  });

  Widget _buildAvatar() {
    final value = avatarUrl?.trim() ?? '';
    if (value.isNotEmpty) {
      if (value.startsWith('assets/')) {
        return CircleAvatar(
          radius: ScreenUtil().setSp(16),
          backgroundImage: AssetImage(value),
          onBackgroundImageError: (_, _) {},
          child: null,
        );
      }

      return CircleAvatar(
        radius: ScreenUtil().setSp(16),
        backgroundImage: NetworkImage(value),
        onBackgroundImageError: (_, _) {},
        child: null,
      );
    }
    return CircleAvatar(
      radius: ScreenUtil().setSp(16),
      backgroundColor: fbLightPrimary.withValues(alpha: 0.3),
      child: Icon(
        Icons.person,
        size: ScreenUtil().setSp(18),
        color: fbDarkPrimary,
      ),
    );
  }

  Widget _buildPostImage() {
    if (!hasImage) {
      return SizedBox(height: ScreenUtil().setHeight(1));
    }

    final value = imageUrl?.trim() ?? '';
    if (value.isNotEmpty) {
      final image = value.startsWith('assets/')
          ? Image.asset(
              value,
              width: double.infinity,
              height: ScreenUtil().setHeight(180),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox.shrink(),
            )
          : Image.network(
              value,
              width: double.infinity,
              height: ScreenUtil().setHeight(180),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox.shrink(),
            );
      return Padding(
        padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: image,
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
      child: SizedBox(
        height: ScreenUtil().setHeight(160),
        width: double.infinity,
        child: const Placeholder(),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: ScreenUtil().setSp(18), color: fbDarkPrimary),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAvatar(),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            // Dynamic Image Area
            _buildPostImage(),
            SizedBox(height: ScreenUtil().setHeight(6)),
            // Action Buttons (Like, Comment, Share)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionButton(
                  icon: Icons.thumb_up,
                  label: numOfLikes.toString(),
                  onPressed: () {
                    debugPrint('Liked');
                  },
                ),
                _buildActionButton(
                  icon: Icons.comment,
                  label: 'Comment',
                  onPressed: () {
                    debugPrint('Comment tapped');
                  },
                ),
                _buildActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onPressed: () {
                    debugPrint('Share tapped');
                  },
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(6)),
            // Comment Input Row
            Row(
              children: [
                _buildAvatar(),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setSp(10),
                      vertical: ScreenUtil().setSp(6),
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(28),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(10),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
