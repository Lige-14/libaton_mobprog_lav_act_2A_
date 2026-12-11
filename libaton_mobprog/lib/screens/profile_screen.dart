import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String profileName = 'Jerico Libaton';
  static const int followers = 1248;
  static const int following = 386;
  static const String coverUrl =
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee';
  static const String avatarUrl = 'assets/images/Profile1.jpg';

  static const List<String> photos = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoRN6QSiYXqIUGvrkUU_U_QAPWB0fFiX39YTEI1LrzMRCfA7LZrfAH-UcJ&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrmMR03kAoxtK43lKOu888uK7hfj0xMKj9s3Ptm2YGKtUmnd4ZJ6wXRh3g&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrmMR03kAoxtK43lKOu888uK7hfj0xMKj9s3Ptm2YGKtUmnd4ZJ6wXRh3g&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrmMR03kAoxtK43lKOu888uK7hfj0xMKj9s3Ptm2YGKtUmnd4ZJ6wXRh3g&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrmMR03kAoxtK43lKOu888uK7hfj0xMKj9s3Ptm2YGKtUmnd4ZJ6wXRh3g&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrmMR03kAoxtK43lKOu888uK7hfj0xMKj9s3Ptm2YGKtUmnd4ZJ6wXRh3g&s=10',
  ];

  Widget _mediaImage({
    required String value,
    required double height,
    required double width,
  }) {
    if (value.trim().isEmpty) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey.shade300,
        child: Icon(
          Icons.image_outlined,
          size: ScreenUtil().setSp(36),
          color: Colors.grey,
        ),
      );
    }

    final url = value.trim();
    if (url.startsWith('assets/')) {
      return Image.asset(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          width: width,
          height: height,
          color: Colors.grey.shade300,
        ),
      );
    }

    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Image.asset(
        avatarUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          width: width,
          height: height,
          color: Colors.grey.shade300,
          child: Icon(Icons.broken_image_outlined, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _profileAvatar() {
    final size = ScreenUtil().setSp(88);
    return CircleAvatar(
      radius: ScreenUtil().setSp(48),
      backgroundColor: Colors.white,
      child: ClipOval(
        child: SizedBox(
          width: size,
          height: size,
          child: avatarUrl.trim().isEmpty
              ? ColoredBox(
                  color: fbLightPrimary,
                  child: Icon(
                    Icons.person,
                    size: ScreenUtil().setSp(48),
                    color: fbDarkPrimary,
                  ),
                )
              : avatarUrl.startsWith('assets/')
              ? Image.asset(
                  avatarUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => ColoredBox(
                    color: fbLightPrimary,
                    child: Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(48),
                      color: fbDarkPrimary,
                    ),
                  ),
                )
              : Image.network(
                  avatarUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => ColoredBox(
                    color: fbLightPrimary,
                    child: Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(48),
                      color: fbDarkPrimary,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _profileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _mediaImage(
          value: coverUrl,
          width: double.infinity,
          height: ScreenUtil().setHeight(190),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setWidth(16),
            ScreenUtil().setHeight(8),
            ScreenUtil().setWidth(16),
            ScreenUtil().setHeight(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Transform.translate(
                    offset: Offset(0, -ScreenUtil().setHeight(36)),
                    child: _profileAvatar(),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomButton(
                          label: 'Follow',
                          icon: Icons.person_add_alt_1,
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomButton(
                          label: 'Message',
                          outlined: true,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Transform.translate(
                offset: Offset(0, -ScreenUtil().setHeight(22)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontSize: ScreenUtil().setSp(22),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(8)),
                    Row(
                      children: [
                        _countText('$followers', 'Followers'),
                        SizedBox(width: ScreenUtil().setWidth(20)),
                        _countText('$following', 'Following'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _countText(String count, String label) {
    return Row(
      children: [
        CustomText(
          text: count,
          fontSize: ScreenUtil().setSp(14),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: ScreenUtil().setWidth(4)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(13),
          color: Colors.grey,
        ),
      ],
    );
  }

  Widget _postsTab() {
    return ListView(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: const [
        PostCard(
          userName: profileName,
          postContent: 'Enjoying the simple moments of everyday life.',
          date: 'December 11',
          numOfLikes: 248,
          hasImage: false,
        ),
        PostCard(
          userName: profileName,
          postContent: 'A new memory from an amazing day.',
          date: 'December 8',
          numOfLikes: 176,
          hasImage: true,
          imageUrl:
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
        ),
      ],
    );
  }

  Widget _aboutTab() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'About',
                fontSize: ScreenUtil().setSp(18),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.school),
                title: Text('National University'),
                subtitle: Text('College of Computing and Technologies'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.location_on),
                title: Text('Lives in Manila, Philippines'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.favorite),
                title: Text('Interested in technology, design, and travel'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.cake),
                title: Text('Birthday: November 27'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(ScreenUtil().setWidth(8)),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: ScreenUtil().setWidth(6),
        mainAxisSpacing: ScreenUtil().setHeight(6),
      ),
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
        child: Image.network(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: Colors.grey.shade300,
            child: const Icon(Icons.broken_image_outlined),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _profileHeader()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarHeaderDelegate(
              TabBar(
                labelColor: fbPrimary,
                unselectedLabelColor: Colors.grey,
                indicatorColor: fbPrimary,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(children: [_postsTab(), _aboutTab(), _photosTab()]),
      ),
    );
  }
}

class _TabBarHeaderDelegate extends SliverPersistentHeaderDelegate {
  _TabBarHeaderDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _TabBarHeaderDelegate oldDelegate) =>
      tabBar != oldDelegate.tabBar;
}
